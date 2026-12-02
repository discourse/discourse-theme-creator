# frozen_string_literal: true

module ThemeCreator
  module GuardianExtension
    def can_edit_theme?(theme)
      super || (theme&.user_id.present? && !!can_edit_user_theme?(theme))
    end
  end
end
