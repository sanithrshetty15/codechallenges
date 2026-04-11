module api
    module v1
        class challengescontroller < ApplicationController

            # GET    /api/v1/challenges  
            def index
                # show all challanges
                @challanges = Challenge.all
                render json: @challenge
            end


            #POST   /api/v1/challenges
            def create
                #create single challenge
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



        end
    end
end