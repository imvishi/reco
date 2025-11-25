module Course
  class Course < Sequent::AggregateRoot
    def initialize(command)
      super(command.aggregate_id)
      apply Events::CourseCreated, course_id: command.course_id
    end

    def remove
      apply Events::CourseRemoved
    end

    on Events::CourseCreated do |event|
      @course_id = event.course_id
    end

    on Events::CourseRemoved do |event|
      @course_id = event.course_id
    end
  end
end
