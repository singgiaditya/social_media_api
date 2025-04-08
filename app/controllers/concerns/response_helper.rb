module ResponseHelper
  def render_success(message, data = {}, status = :ok)
    render json: { success: true, message:, data: }, status: status
  end

  def render_error(error, status = :unprocessable_entity)
    render json: { success: false, error: }, status: status
  end
end
