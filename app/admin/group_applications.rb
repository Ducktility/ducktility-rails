ActiveAdmin.register GroupApplication do
  # Specify parameters which should be permitted for assignment
  permit_params :name, :type, :status, :group_type, :logo

  # or consider:
  #
  # permit_params do
  #   permitted = [:name, :type, :status, :group_type]
  #   permitted << :other if params[:action] == 'create' && current_user.admin?
  #   permitted
  # end

  # For security, limit the actions that should be available
  actions :all, except: [ :create, :new ]


  # Add or remove columns to toggle their visibility in the index action
  index do
    selectable_column
    id_column
    column :name
    column :status do |group_application|
      GroupApplication.status_korean[group_application.status_before_type_cast]
    end
    column :created_at
    column :updated_at
    column :group_type do |group_application|
      GroupApplication.group_type_korean[group_application.group_type_before_type_cast]
    end
    column :logo do |group_application|
      if group_application.logo.attached?
        image_tag Rails.application.routes.url_helpers.rails_blob_path(group_application.logo), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;"
      else
        "No image attached"
      end
    end
    column :artist_applications do |group_application|
      group_application.artist_applications.map { |artist_application| artist_application.name }.join(", ")
    end
    actions do |group_application|
      item "승인", admin_group_application_path(group_application, group_application: { status: "approved" }), method: :patch
      item "거절", admin_group_application_path(group_application, group_application: { status: "rejected" }), method: :patch
    end
  end

  controller do
    def update
      group_application = GroupApplication.find(params[:id])
      group_application.update(status: params[:group_application][:status])
      if group_application.status == "approved"
        group = Group.create(name: group_application.name, group_type: group_application.group_type, slug: "")
        if group_application.logo.attached?
          group.logo.attach(group_application.logo.blob)
        end
        group_application.artist_applications.each do |artist_application|
          artist = Artist.create(name: artist_application.name, group: group)
          if artist_application.profile_image.attached?
            artist.profile_image.attach(artist_application.profile_image.blob)
          end
        end
      else
        group = Group.find_by(name: group_application.name)
        if group
          artists = Artist.where(group: group)
          artists.each do |artist|
            artist.profile_image.purge
            artist.destroy
          end
          group.logo.purge
          group.destroy
        end
      end
      redirect_to admin_group_applications_path, notice: "Group application status updated"
    end
  end

  # Add or remove rows to toggle their visibility in the show action
  show do
    attributes_table_for(resource) do
      row :id
      row :name
      row :status do
        GroupApplication.status_korean[resource.status_before_type_cast]
      end
      row :group_type do
        GroupApplication.group_type_korean[resource.group_type_before_type_cast]
      end
      row :logo do
        if resource.logo.attached?
          image_tag Rails.application.routes.url_helpers.rails_blob_path(resource.logo), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;"
        else
          "No image attached"
        end
      end
      row :artist_applications do |group_application|
        group_application.artist_applications.map { |artist_application| artist_application.name }.join(", ")
      end
      row :created_at
      row :updated_at
    end
  end
end
