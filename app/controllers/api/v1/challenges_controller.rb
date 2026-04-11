module Api
    module V1
        class ChallengesController < ApplicationController

            # GET    /api/v1/challenges  
            def index
                # show all challanges
                @challanges = Challenge.all
                render json: @challenges
            end


            #POST   /api/v1/challenges
            def create
                challenge = Challenge.new(title:"sanith shetty",description:"python is better but not than ruby",start_date: Date.today , end_date: Date.today + 15.days)
                if challenge.save
                    render json: {message: "Challenge added successfully", data: challenge}
                else 
                    render json: {message: "Failed to add Challenge", data: challenge}
                end
            end
            
            #GET    /api/v1/challenges/:id
            def show
                # shows single challenege
            end

            # PATCH/PUT  /api/v1/challenges/:id
            def update
                #update single challenge
            end

            # DELETE /api/v1/challenges/:id
            def destroy
                #update single challenge
            end

           private
           def challenges_params
            params.require(:challenge).permit(:title, :description , :start_date , :end_date)
           end
        end
    end
end