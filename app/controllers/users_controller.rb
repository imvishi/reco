class UsersController < ApplicationController

  def next_course
    user_enrolled_course = EnrollmentRecord.where(user_id: params[:id]).pluck(:course_id)
    next_recommended_course = CourseRecord.where.not(course_id:user_enrolled_course).first

    if next_recommended_course
      render json: { next_course: next_recommended_course.title }, status: :ok
    else
      render json: { next_course: 'No Course found' }, status: :ok
    end
  end
end
