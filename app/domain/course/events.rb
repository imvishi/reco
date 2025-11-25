module Course
  module Events
    class CourseCreated < Sequent::Event
      attrs course_id: Integer
      attrs course_title: String
    end

    class CourseUpdated < Sequent::Event
      attrs course_id: Integer
      attrs course_title: String
    end

    class CourseRemoved < Sequent::Event
      attrs course_id: Integer
    end
  end
end
