module Course
  module Events
    class CourseCreated < Sequent::Event
      attrs course_id: Integer
    end

    class CourseRemoved < Sequent::Event
      attrs course_id: Integer
    end
  end
end
