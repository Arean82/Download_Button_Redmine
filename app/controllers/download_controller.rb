require 'zip'

class DownloadController < ApplicationController
    before_action :find_project, :find_download_button, only: [:edit]
    before_action :find_issue_for_zip, only: [:issue_attachments]
    accept_api_auth :edit, :issue_attachments

    def edit
        settings = Setting.respond_to?(:plugin_download_button) && Setting.plugin_download_button.is_a?(Hash) ? Setting.plugin_download_button : {}
        return render_403 if settings['disable_project_settings'].to_s == '1'

        if request.post?
            if @download
                if download_params[:file_id].to_i < 0 && download_params[:url].blank?
                    @download.destroy
                    @download = nil
                else
                    @download.update(download_params)
                end
            else
                @download = DownloadButton.new(download_params.merge(project: @project))
                @download.save
            end
        end

        respond_to do |format|
            format.js
            format.html { redirect_to settings_project_path(@project, tab: 'download') }
            format.api do
                if @download && @download.errors.any?
                    render_validation_errors(@download)
                else
                    render json: {
                      download_button: @download ? @download.as_json(only: [:id, :project_id, :disabled, :label, :package, :include_version, :file_id, :url]) : nil
                    }
                end
            end
        end
    end

    def issue_attachments
        settings = Setting.respond_to?(:plugin_download_button) && Setting.plugin_download_button.is_a?(Hash) ? Setting.plugin_download_button : {}
        return render_404 if settings['enable_issue_zip'].to_s == '0'

        attachments = @issue.attachments.select { |att| att.readable? && File.exist?(att.diskfile) }
        if attachments.empty?
            redirect_to issue_path(@issue), alert: 'No attachments available to download.'
            return
        end

        zip_file = Tempfile.new(["issue_#{@issue.id}_attachments", '.zip'], binmode: true)
        begin
            used_names = {}
            Zip::OutputStream.open(zip_file.path) do |zos|
                attachments.each do |att|
                    entry_name = unique_zip_entry_name(att.filename.to_s, used_names)
                    zos.put_next_entry(entry_name)
                    File.open(att.diskfile, 'rb') { |f| IO.copy_stream(f, zos) }
                end
            end

            data = File.binread(zip_file.path)
            send_data data,
                      filename: "issue_#{@issue.id}_attachments.zip",
                      type: 'application/zip',
                      disposition: 'attachment'
        ensure
            zip_file.close
            zip_file.unlink
        end
    end

private

    def download_params
        params.require(:download).permit(:disabled, :label, :package, :include_version, :file_id, :url)
    end

    def find_project
        @project = Project.find(params[:id])
        render_404 unless @project.versions.any?
    rescue ActiveRecord::RecordNotFound
        render_404
    end

    def find_download_button
        @download = DownloadButton.find_by(project_id: @project.id)
    end

    def find_issue_for_zip
        @issue = Issue.find(params[:id])
        return render_403 unless @issue.visible?
        @project = @issue.project
    rescue ActiveRecord::RecordNotFound
        render_404
    end

    def unique_zip_entry_name(filename, used_names)
        safe = File.basename(filename.to_s)
        safe = 'attachment' if safe.blank?
        return safe.tap { |n| used_names[n] = true } unless used_names.key?(safe)

        ext = File.extname(safe)
        base = ext.empty? ? safe : safe[0, safe.length - ext.length]
        counter = 1
        loop do
            candidate = "#{base}_#{counter}#{ext}"
            return candidate.tap { |n| used_names[n] = true } unless used_names.key?(candidate)
            counter += 1
        end
    end

end
