class SermonsController < ApplicationController
  before_action :set_sermon, only: %i[ show edit update destroy ]

  # GET /sermons or /sermons.json
  def index
    @sermons = Sermon.all
  end

  # GET /sermons/1 or /sermons/1.json
  def show
  end

  # GET /sermons/new
  def new
    @sermon = Sermon.new
  end

  # GET /sermons/1/edit
  def edit
  end

  # POST /sermons or /sermons.json
  def create
    @sermon = Sermon.new(sermon_params)

    respond_to do |format|
      if @sermon.save
        format.html { redirect_to @sermon, notice: "Sermon was successfully created." }
        format.json { render :show, status: :created, location: @sermon }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @sermon.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /sermons/1 or /sermons/1.json
  def update
    respond_to do |format|
      if @sermon.update(sermon_params)
        format.html { redirect_to @sermon, notice: "Sermon was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @sermon }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @sermon.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /sermons/1 or /sermons/1.json
  def destroy
    @sermon.destroy!

    respond_to do |format|
      format.html { redirect_to sermons_path, notice: "Sermon was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sermon
      @sermon = Sermon.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def sermon_params
      params.expect(sermon: [ :title, :preacher, :date, :audio_url, :video_url ])
    end
end
