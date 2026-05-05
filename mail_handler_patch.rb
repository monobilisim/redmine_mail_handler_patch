# config/initializers/mail_handler_patch.rb

Rails.application.config.to_prepare do
  MailHandler.prepend(Module.new do
    def receive(email, options={})
      if email.reply_to.present?
        reply_to = email.reply_to.to_a.first.to_s.strip
        from = email.from.to_a.first.to_s.strip

        if reply_to != from
          email.from = [reply_to]
          logger&.info "MailHandler: overriding From [#{from}] with Reply-To [#{reply_to}]"
        end
      end

      super
    end
  end)
end
