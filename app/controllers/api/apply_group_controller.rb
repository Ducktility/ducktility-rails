class Api::ApplyGroupController < Api::BaseController
  def create
    @group_application = GroupApplication.find_by(name: group_application_params[:name])

    if @group_application.nil?
      @group_application = GroupApplication.new(group_application_params.merge(status: 0))

      if @group_application.save
        if group_application_params[:members_attributes].present?
          members_array = group_application_params[:members_attributes].values
          members_array.each do |member_params|
            @group_application.artist_applications.create(member_params)
          end
        end
        render json: { message: "Group application created successfully" }, status: :created
      else
        render json: { errors: @group_application.errors.full_messages }, status: :unprocessable_entity
      end
    else
      if group_application_params[:members_attributes].present?
        members_array = group_application_params[:members_attributes].values
        members_array.each do |member_params|
          @group_application.artist_applications.create(member_params)
        end
      end
      @group_application.update(application_count: @group_application.application_count + 1)
      render json: { message: "Group application updated successfully" }, status: :ok
    end
  end

  private

  def group_application_params
    params.require(:group_application).permit(
      :name,
      :group_type,
      :logo,
      members_attributes: [ :name, :profile_image ]
    )
  end
end
