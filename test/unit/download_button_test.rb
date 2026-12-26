require File.expand_path('../../test_helper', __FILE__)

class DownloadButtonTest < ActiveSupport::TestCase
  fixtures :projects, :versions, :attachments

  def test_valid_with_project
    project = Project.find(1)
    button = DownloadButton.new(project: project, label: 'Get', package: 'Demo', file_id: 0)
    assert button.valid?
  end

  def test_requires_url_when_external_and_enabled
    project = Project.find(1)
    button = DownloadButton.new(project: project, disabled: false, file_id: -1, url: '')
    assert_not button.valid?
    assert button.errors[:url].any?
  end

  def test_rejects_non_http_url
    project = Project.find(1)
    button = DownloadButton.new(project: project, disabled: false, file_id: -1, url: 'javascript:alert(1)')
    assert_not button.valid?
    assert button.errors[:url].any?
  end

  def test_accepts_https_url
    project = Project.find(1)
    button = DownloadButton.new(project: project, disabled: false, file_id: -1, url: 'https://example.com/app.zip')
    assert button.valid?
  end
end
