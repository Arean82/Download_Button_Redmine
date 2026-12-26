module DownloadVersionsControllerPatch
    def create
        super
        if flash[:notice] && update_download_button(@version)
            flash[:warning] = l(:warning_file_id_reset_to_automatic)
        end
    end

    def update
        super
        if flash[:notice] && update_download_button(@version)
            flash[:warning] = l(:warning_file_id_reset_to_automatic)
        end
    end

    private

    def update_download_button(version)
        if version&.closed?
            download = DownloadButton.find_by(project_id: version.project.id)
            if download && download.file_id.to_i > 0
                attachment = Attachment.find_by(id: download.file_id.to_i)
                if attachment && (attachment.container <=> version) < 0
                    Rails.logger.debug "Switching to automatic file detection for download button: #{download.id} (project id: #{download.project_id})"
                    download.update(file_id: 0, url: nil)
                    return true
                end
            end
        end
        false
    end
end
