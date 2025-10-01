class Permission < ApplicationRecord
  # Associations
  has_many :user_permissions, dependent: :destroy
  has_many :users, through: :user_permissions

  # Validations
  validates :resource, presence: true
  validates :action, presence: true
  validates :resource, uniqueness: { scope: :action }

  # Scopes
  scope :for_resource, ->(resource) { where(resource: resource) }
  scope :for_action, ->(action) { where(action: action) }

  # Class methods
  def self.create_default_permissions
    resources = %w[users students teachers courses subjects grades attendance transcripts reports dashboard analytics]
    actions = %w[create read update destroy]

    resources.each do |resource|
      actions.each do |action|
        find_or_create_by(resource: resource, action: action)
      end
    end

    # Special permissions
    find_or_create_by(resource: 'dashboard', action: 'read')
    find_or_create_by(resource: 'analytics', action: 'read')
  end
end
