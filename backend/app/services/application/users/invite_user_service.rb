# frozen_string_literal: true

module Application
  module Users
    class InviteUserService
      def self.call(**args) = new(**args).call

      def initialize(account:, inviter:, email:, role:)
        @account = account
        @inviter = inviter
        @email   = email
        @role    = role
      end

      def call
        ActiveRecord::Base.transaction do
          user = User.find_or_initialize_by(email: @email)

          if user.new_record?
            user.assign_attributes(
              first_name: @email.split("@").first,
              last_name:  "Invited",
              password:   SecureRandom.hex(16),
              status:     "INVITED",
              locale:     "en"
            )
            user.skip_confirmation! if user.respond_to?(:skip_confirmation!)
            user.save!
          end

          invitation_token = SecureRandom.urlsafe_base64(32)

          account_user = AccountUser.create!(
            account:              @account,
            user:                 user,
            role:                 @role,
            status:               "INVITED",
            invitation_token:     invitation_token,
            invited_by_user_id:   @inviter.id
          )

          UserMailer.invitation(
            user:    user,
            account: @account,
            inviter: @inviter,
            role:    @role
          ).deliver_later

          { success: true, user: user, account_user: account_user }
        end
      rescue ActiveRecord::RecordInvalid => e
        { success: false, errors: e.record.errors.full_messages }
      end
    end
  end
end
