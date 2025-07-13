class InputSourcesController < ApplicationController
  def new
    @input_source = current_user.input_sources.new
  end

  def create
    @input_source = current_user.input_sources.new(input_source_params)

    if @input_source.save
      redirect_to dashboard_path, notice: 'Input source was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def input_source_params
    params.require(:input_source).permit(:source_type, :source_data, :source_file)
  end
end 