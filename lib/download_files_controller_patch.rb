module DownloadFilesControllerPatch
    def create
        super
        container = params[:version_id].blank? ? @project : @project.versions.find_by(id: params[:version_id])
        if container.is_a?(Version)
            if container.closed?
                download = DownloadButton.find_by(project_id: @project.id)
                if download && download.file_id.to_i > 0
                    attachment = Attachment.find_by(id: download.file_id.to_i)
                    if attachment && (attachment.container <=> container) == 0
                        flash[:warning] = l(:warning_consider_changing_file)
                    end
                end
            else
                flash[:warning] = "#{l(:warning_wont_be_used_for_download_button)}: #{l(:warning_version_not_closed)}"
            end
        else
            flash[:warning] = "#{l(:warning_wont_be_used_for_download_button)}: #{l(:warning_not_in_version)}"
        end
    end
end
