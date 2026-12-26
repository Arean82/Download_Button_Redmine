module DownloadAttachmentsControllerPatch
    def destroy
        if @attachment.container.is_a?(Version) && @attachment.container.closed?
            download = DownloadButton.find_by(project_id: @attachment.container.project.id)
            if download && download.file_id.to_i > 0
                download.update(file_id: 0)
                flash[:warning] = l(:warning_file_id_reset_to_automatic)
            end
        end
        super
    end
end
