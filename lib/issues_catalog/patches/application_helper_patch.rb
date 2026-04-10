require_dependency 'application_helper'

module IssuesCatalog
  module ApplicationHelperPatch
    def page_header_title
      if controller_name == 'issues_catalog' &&
         action_name == 'index' &&
         @project.present?

        content_tag(:span, class: 'project-title-select') do
          select_tag(
            'catalog_project_selector',
            options_from_collection_for_select(
              Project.visible.active.sorted,
              :identifier,
              :name,
              @project.identifier
            ),
            onchange: "if(this.value){ location.href='/projects/' + this.value + '/issues_catalog'; }"
          )
        end
      else
        super
      end
    end
  end
end