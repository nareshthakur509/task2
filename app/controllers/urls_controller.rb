class UrlsController < ApplicationController

    skip_before_action :verify_authenticity_token

    before_action :set_url, only: [:show, :destroy, :update]

    def create
        @url = Url.new(url_params)
        if @url.save!
            render json: @url, status: :created
        else
            render json: {errors: @url.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def show
        if @url && (@url.expires_at.nil? || @url.expires_at > Time.current)
            @url.increment!(:click_count)
            render json: @url, status: :ok
        else
            render json: {errors: "Url not found or expired" }, status: :not_found  
        end
    end

    def index
        @urls =  Url.all
            render json: @urls
    end

    def update
        if @url.update(url_params)
            render json: @url
        else
            render json: {errors: @url.errors.full_messages }, status: :unprocessable_entity 
        end
    end

    def destroy
        if @url.update(url_params)
            render json: @url
        else
            render json: {errors: @url.errors.full_messages }, status: :unprocessable_entity 
        end
    end


    private

    def url_params
        params.require(:url).permit(:original_url, :expires_at, :short_code)
    end

    def set_url
        @url = Url.find_by(short_code: params[:short_code])
        @url ||= Url.find(params[:id]) if params[:id]
    end

end
