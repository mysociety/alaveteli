class AdminPublicBodyChangeRequestsController < AdminController
  include Admin::Searchable
  include Admin::Sortable

  before_action :set_change_request, only: [:destroy, :edit, :update]

  sortable default: :updated_at_desc, relevance: :indexed_search?,
           only: [:index]

  TABS = %w[updates additions closed].freeze

  def index
    @query = params[:query]
    @query = nil if @query == ''

    @tab = TABS.include?(params[:tab]) ? params[:tab] : TABS.first

    @open_counts = {
      'updates' => open_updates.count,
      'additions' => open_additions.count
    }

    if @query.nil?
      change_requests = tab_scope
    else
      change_requests = tab_scope.search_scope(
        @query,
        backend: :postgresql,
        admin_mode: true,
        exact_mode: true
      )
    end

    @change_requests = measure_search(
      sorted(
        change_requests.includes(:user, public_body: :translations)
      ).paginate(page: params[:page], per_page: 100)
    )
  end

  def destroy
    @change_request.destroy

    redirect_to admin_change_requests_path
  end

  def edit
    @full_edit = params[:full_edit]
    if @full_edit
      @title = 'Edit change request'
    else
      @title = 'Close change request'
    end
  end

  def update
    @full_edit = params[:commit] == 'Save'

    if @full_edit

      @change_request.update!(change_request_params)
      flash[:notice] = "Change request successfully updated."

      render action: 'edit'
    else
      @change_request.close!

      if params[:subject] && params[:response]
        @change_request.
          user_response(params[:subject], params[:response]).
          deliver_now
        flash[:notice] =
          'The change request has been closed and the user has been notified'
      else
        flash[:notice] = 'The change request has been closed'
      end

      redirect_to admin_change_requests_path(tab: tab_for(@change_request))
    end
  end

  private

  def tab_for(change_request)
    change_request.addition? ? 'additions' : 'updates'
  end

  def tab_scope
    case @tab
    when 'updates' then open_updates
    when 'additions' then open_additions
    when 'closed' then PublicBodyChangeRequest.closed
    end
  end

  def open_updates
    PublicBodyChangeRequest.open.updates
  end

  def open_additions
    PublicBodyChangeRequest.open.additions
  end

  def change_request_params
    if params[:change_request]
      params.
        require(:change_request).
        permit(
          :user_name,
          :user_email,
          :public_body_name,
          :public_body_email,
          :source_url,
          :notes,
          :is_open
        ) 
    else
      {}
    end
  end

  def set_change_request
    @change_request = PublicBodyChangeRequest.find(params[:id])
  end
end
