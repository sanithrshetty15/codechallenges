module Api
    module V1
        class ChallengesController < ApplicationController
            before_action :set_challenge, only: %i[show update destroy]

            # GET    /api/v1/challenges  
            def index
                # show all challanges
                @challanges = Challenge.all
                render json: @challenges
            end


            #POST   /api/v1/challenges
            def create
                if @challenge.save
                    render json: {message: "Challenge added successfully", data: @challenge}
                else 
                    render json: {message: "Failed to add Challenge", data: @challenge.errors}
                end
            end
            
            #GET    /api/v1/challenges/:id
            def show
                challenge = Challenge.find(params{:id})
                if @challenge
                    render json: { message: "challenge found",data: @challenge}
                else
                    render json: {message: "challenge not found",data: @challenge.errors}
                end
            end

            # PATCH/PUT  /api/v1/challenges/:id
            def update
                if @challenge.update(challenges_params)
                    render json: { message: "challenge found",data: @challenge}
                else
                    render json: {message: "challenge not found",data: @challenge.errors}
                end
            end

            # DELETE /api/v1/challenges/:id
            def destroy
                if @challenge.destroy
                    render json: { message: "challenge deleted",data: @challenge}
                else
                    render json: {message: "challenge not found",data: @challenge.errors}
                end
            end

           private
           def set_challenge
            @challange = Challenge.find(params[:id])
           end


           def challenges_params
            params.require(:challenge).permit(:title, :description , :start_date , :end_date)
           end
        end
    end
end