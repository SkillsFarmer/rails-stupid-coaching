class AnswersController < ApplicationController
  def answer
    @question = params[:question]
    @answer = if @question.ends_with?('?')
                'Silly question, get dressed and go to work!'
              elsif @question == 'I am going to work'
                'Great!'
              else
                "I don't care, get dressed and go to work!"
              end
    @answer
  end
end
