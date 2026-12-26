class DownloadController < ApplicationController
    before_action :find_project
    before_action :find_download_button

    def edit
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

end
