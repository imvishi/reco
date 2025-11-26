module Internal
  class CoursesController < ApplicationController

    before_action :getCourseRecord, only: [:update, :destroy]

    def create
      command = Course::Commands::CreateCourse.new(
        aggregate_id: Sequent.new_uuid,
        course_id: course_params[:id],
        course_title: course_params[:title]
      )
      Sequent.command_service.execute_commands(command)
      render json: { success: 'Course Created Successfully' }, status: :ok
    rescue Sequent::Core::CommandNotValid => e
      render json: {error: e.message}, status: :unprocessable_entity
    end

    def update
      command = Course::Commands::UpdateCourse.new(
        aggregate_id: @course_record.aggregate_id,
        course_id: course_params[:id],
        course_title: course_params[:title]
      )
      Sequent.command_service.execute_commands(command)
      render json: { success: 'Course Updated Successfully' }, status: :ok
    rescue Sequent::Core::CommandNotValid => e
      render json: {error: e.message}, status: :unprocessable_entity
    end

    def destroy
      command = Course::Commands::RemoveCourse.new(
        aggregate_id: @course_record.aggregate_id,
        course_id: params[:id],
      )
      Sequent.command_service.execute_commands(command)
      render json: { success: 'Course Deleted Successfully' }, status: :ok
    rescue Sequent::Core::CommandNotValid => e
      render json: {error: e.message}, status: :unprocessable_entity
    end

    def enroll
      enrollment = EnrollmentRecord.find_by(user_id: enroll_course_params[:user_id], 
                                            course_id: enroll_course_params[:id]
                                            )
      if enrollment
        render json: { error: 'user already enrolled' }, status: :unprocessable_entity
        return
      end

      command = Enrollment::Commands::EnrollToCourse.new(
        aggregate_id: Sequent.new_uuid,
        course_id: enroll_course_params[:id],
        student_id: enroll_course_params[:user_id]
      )
      Sequent.command_service.execute_commands(command)
      render json: { success: 'Enrolled Successfully' }, status: :ok
    rescue Sequent::Core::CommandNotValid => e
      render json: {error: e.message}, status: :unprocessable_entity
    end

    private

    def getCourseRecord
      @course_record = CourseRecord.find_by(course_id: params[:id])
    end

    def course_params
      params.require(:course).permit(:title, :id)
    end

    def enroll_course_params
      params.permit(:user_id, :id)
    end
  end
end