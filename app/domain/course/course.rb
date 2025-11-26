module Course
  class Course < Sequent::AggregateRoot
    def initialize(command)
      super(command.aggregate_id)
      apply Events::CourseCreated, course_id: command.course_id, course_title: command.course_title
    end

    def remove
      apply Events::CourseRemoved
    end

    def update(command)
      apply Events::CourseUpdated, course_id: command.course_id, course_title: command.course_title
    end

    on Events::CourseCreated do |event|
      @course_id = event.course_id
      @course_title = event.course_title
    end

    on Events::CourseUpdated do |event|
      @course_id = event.course_id
      @course_title = event.course_title
    end

    on Events::CourseRemoved do |event|
      @course_id = event.course_id
    end
  end
end
