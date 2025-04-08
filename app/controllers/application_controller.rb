class ApplicationController < ActionController::API
    include ResponseHelper

    rescue_from ActiveController::ParameterMissing, with: :handle_missing_params
    rescue_from ActiveRecord::RecordNotFound, with: :handle_data_not_found

    private
    def handle_missing_params(exceptions)
        render_error(exceptions.message, :bad_request)
    end

    def handle_data_not_found(exceptions)
        render_error(exceptions.message, :not_found)
    end

rescue
end
