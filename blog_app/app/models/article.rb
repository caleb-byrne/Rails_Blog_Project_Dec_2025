class Article < ApplicationRecord
  belongs_to :user  # if you add this relationship
  validates :title, :content, presence: true

  before_save :make_title_pretty

  private

  def make_title_pretty
    self.title = title.titleize
  end
end
