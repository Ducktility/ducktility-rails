ActiveAdmin.register ArtistApplication do
  # Specify parameters which should be permitted for assignment
  permit_params :name, :group_application_id, :profile_image

  # or consider:
  #
  # permit_params do
  #   permitted = [:name, :group_application_id]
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
    column :group_application
    column :profile_image do |artist_application|
      if artist_application.profile_image.attached?
        image_tag Rails.application.routes.url_helpers.rails_blob_path(artist_application.profile_image), style: "width: 100px; height: 100px; object-fit: cover;"
      else
        "No image attached"
      end
    end
    column :created_at
    column :updated_at
    actions
  end

  # Add or remove rows to toggle their visibility in the show action
  show do
    attributes_table_for(resource) do
      row :id
      row :name
      row :group_application
      row :profile_image do
        if resource.profile_image.attached?
          image_tag blob_url(resource.profile_image), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;"
        else
          "No image attached"
        end
      end
      row :created_at
      row :updated_at
    end
  end

  # Add or remove fields to toggle their visibility in the form
  form do |f|
    f.semantic_errors(*f.object.errors.attribute_names)
    f.inputs do
      f.input :name
      f.input :profile_image, as: :file, hint: f.object.profile_image.present? ? image_tag(blob_url(f.object.profile_image), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;") : "No image attached"
    end
    f.actions
  end
end
