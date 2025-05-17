# frozen_string_literal: true

class Api::BaseController < Api::ApiController
  layout "api/base"
  before_action :setup_layout_elements

  def setup_layout_elements
    @status = :ok
    @errors = nil
  end
end
