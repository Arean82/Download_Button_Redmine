require 'redmine'

require_relative 'lib/download_hook'
require_relative 'lib/download_versions_controller_patch'
require_relative 'lib/download_files_controller_patch'
require_relative 'lib/download_attachments_controller_patch'
require_relative 'lib/download_projects_helper_patch'

Rails.logger.info 'Starting Download Plugin for Redmine'

Rails.configuration.to_prepare do
    unless ActionView::Base.included_modules.include?(DownloadHelper)
        ActionView::Base.include(DownloadHelper)
    end
    unless VersionsController.included_modules.include?(DownloadVersionsControllerPatch)
        VersionsController.prepend(DownloadVersionsControllerPatch)
    end
    unless FilesController.included_modules.include?(DownloadFilesControllerPatch)
        FilesController.prepend(DownloadFilesControllerPatch)
    end
    unless AttachmentsController.included_modules.include?(DownloadAttachmentsControllerPatch)
        AttachmentsController.prepend(DownloadAttachmentsControllerPatch)
    end
    unless ProjectsHelper.included_modules.include?(DownloadProjectsHelperPatch)
        ProjectsHelper.prepend(DownloadProjectsHelperPatch)
    end
end

Redmine::Plugin.register :download_button do
    name 'Download button'
    author 'Arean Narrayan (originally by Andriy Lesyuk)'
    author_url 'https://github.com/Arean82'
    description 'Adds Download button to projects.'
    url 'https://github.com/Arean82/Download_Button_Redmine'
    version '1.0.0'
    requires_redmine version_or_higher: '6.0.0'

    settings default: {
      'global_enabled'           => '1',
      'disable_project_settings' => '0',
      'default_label'            => 'Download',
      'button_style'           => 'modern',
      'theme_mode'             => 'auto',
      'show_on_overview'       => '1',
      'show_on_activity'       => '1',
      'show_on_wiki'           => '1',
      'show_on_versions'       => '1',
      'show_file_meta'         => '1',
      'show_counter'           => '1',
      'show_checksum'          => '0',
      'show_releases_dropdown' => '1',
      'fallback_open_versions' => '0',
      'enable_issue_zip'       => '1',
      'issue_zip_style'        => 'image_green'
    }, partial: 'settings/download_settings'

    permission :manage_download_button, { projects: :settings, download: :edit }, require: :member
end

Redmine::WikiFormatting::Macros.register do
    desc 'Inserts Download button in Wiki page.'
    macro :download do |page, args|
        button = ''

        options = {}
        args.each do |arg|
            if arg.include?('=')
                key, value = arg.split('=', 2)
                options[key.downcase.to_sym] = value
            end
        end

        if options[:project]
            project = Project.find_by(identifier: options[:project])
        elsif page.respond_to?(:project)
            project = page.project
        end

        if project && project.versions.any?
            download = DownloadButton.from_options(project, options)
            if download && !download.disabled?
                latest = latest_version(project)
                if latest && download.version && latest.id != download.version.id
                    options[:class] = 'old-version'
                end
                button = download_button(project, download, options)
            end
        end

        button
    end
end
