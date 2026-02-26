require "test_helper"

class ViewsTest < ActionDispatch::IntegrationTest
  test "visiting a link records a view" do
    link = links(:one)
    original_views_count = link.views.count
    assert_difference "View.count" do
    get view_path(link)
    assert_equal original_views_count + 1, link.reload.views.count
    end
  end

  test "visiting a link redirects to the URL" do
    link = links(:one)
    get view_path(link)
    assert_redirected_to link.url
  end
end
