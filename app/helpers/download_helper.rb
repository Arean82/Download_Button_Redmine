module DownloadHelper

    def download_settings
        Setting.respond_to?(:plugin_download_button) && Setting.plugin_download_button.is_a?(Hash) ? Setting.plugin_download_button : {}
    end

    def download_button(project, download = nil, options = {})
        settings = download_settings
        return '' if settings['global_enabled'].to_s == '0' && !options[:force]

        version = nil
        attachment = nil
        if download && download.file_id.to_i > 0
            attachment = Attachment.find_by(id: download.file_id.to_i)
            if attachment && attachment.container.is_a?(Version)
                version = attachment.container
            end
        end
        version = latest_version(project) if version.nil?
        if attachment.nil? && version && version.attachments.any? && (!download || download.file_id.to_i >= 0)
            attachment = version.attachments.last
        end

        if version && (options[:force] || version.attachments.any? || (download && download.file_id.to_i < 0))
            older_versions = []
            if settings['show_releases_dropdown'].to_s == '1' && !options[:hide_dropdown]
                older_versions = all_download_versions(project).reject { |v| v.id == version.id }
            end

            return render(partial: 'download/button',
                          locals: {
                            label:          download_label(version, download, options),
                            package:        download_package(version, download, options),
                            link:           download_link(version, download),
                            style:          options[:class],
                            align:          options[:align],
                            attachment:     attachment,
                            older_versions: older_versions,
                            settings:       settings,
                            platform:       options[:platform]
                          })
        end
        ''
    end

private

    def all_download_versions(project)
        fallback = download_settings['fallback_open_versions'].to_s == '1'
        versions = project.versions.joins(:attachments).distinct.to_a.sort.reverse
        closed = versions.select { |v| v.is_a?(Version) && v.closed? }
        return closed if closed.any? || !fallback
        versions.select { |v| v.is_a?(Version) }
    end

    def latest_version(project)
        all_download_versions(project).first
    end

    def download_link(version, download)
        if download && download.file_id.to_i < 0
            download.url
        elsif download && download.file_id.to_i > 0
            attachment = Attachment.find_by(id: download.file_id.to_i)
            if attachment
                url_for(
                    controller: 'attachments',
                    action:     'download',
                    id:         attachment,
                    filename:   attachment.filename
                )
            end
        elsif version.attachments.any?
            url_for(
                controller: 'attachments',
                action:     'download',
                id:         version.attachments.last,
                filename:   version.attachments.last.filename
            )
        end
    end

    def default_download_label
        download_settings['default_label'].presence || l(:locale_download)
    end

    def download_label(version, download = nil, options = {})
        if options[:platform].present?
            return "#{default_download_label} (#{h(options[:platform])})"
        end
        if download && download.file_id.to_i < 0
            download.label.present? ? h(download.label) : default_download_label
        elsif version.attachments_visible?
            download && download.label.present? ? h(download.label) : default_download_label
        else
            l(:locale_authorize)
        end
    end

    def download_package(version, download = nil, options = {})
        package = ''
        if download && download.file_id.to_i < 0
            package = download.package.present? ? h(download.package) : h(version.project.name)
            package += ' ' + h(version.name) if download.include_version?
        elsif version.attachments_visible?
            package = download && download.package.present? ? h(download.package) : h(version.project.name)
            package += ' ' + h(version.name) if !download || download.include_version?
        else
            package = l(:locale_to_download)
        end
        package
    end

end
