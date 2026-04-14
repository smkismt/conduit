require "test_helper"

class ArticleTest < ActiveSupport::TestCase
  def setup
    @article = Article.new(title: "Example Title", description: "Example Description", body: "Example Body", tag_list: "Example Tag")
  end

  test "should be valid" do
    assert @article.valid?
  end
end
