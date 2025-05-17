ActiveAdmin.register Group do
  # Specify parameters which should be permitted for assignment
  permit_params :name, :slug, :logo, :group_type

  # or consider:
  #
  # permit_params do
  #   permitted = [:name, :slug]
  #   permitted << :other if params[:action] == 'create' && current_user.admin?
  #   permitted
  # end

  # For security, limit the actions that should be available
  actions :all, except: []

  # Add or remove columns to toggle their visibility in the index action
  index do
    selectable_column
    id_column
    column :name
    column :slug
    column :logo do |group|
      if group.logo.attached?
        image_tag Rails.application.routes.url_helpers.rails_blob_path(group.logo), style: "width: 100px; height: 100px; object-fit: contain;"
      else
        "No image attached"
      end
    end
    column :group_type do |group|
      Group.group_type_korean[group.group_type_before_type_cast]
    end
    actions
  end

  # Add or remove rows to toggle their visibility in the show action
  show do
    attributes_table_for(resource) do
      row :id
      row :name
      row :slug
      row :logo do
        if resource.logo.attached?
          image_tag Rails.application.routes.url_helpers.rails_blob_path(resource.logo), style: "width: 100px; height: 100px; object-fit: contain;"
        else
          "No image attached"
        end
      end
      row :group_type do
        Group.group_type_korean[resource.group_type_before_type_cast]
      end
    end
  end

  # Add or remove fields to toggle their visibility in the form
  form do |f|
    f.semantic_errors(*f.object.errors.attribute_names)
    f.inputs do
      f.input :name
      f.input :slug
      f.input :logo, as: :file, hint: f.object.logo.present? ? image_tag(Rails.application.routes.url_helpers.rails_blob_path(f.object.logo), style: "width: 100px; height: 100px; object-fit: cover; border-radius: 50%;") : "No image attached"
      f.input :group_type
    end
    f.actions
  end
end
