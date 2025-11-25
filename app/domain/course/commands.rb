module Course
  module Commands
    class CreateCourse < Sequent::Command
      attrs course_id: Integer
      attrs course_title: String
      validates :course_id, presence: true
    end

    class UpdateCourse < Sequent::Command
      attrs course_id: Integer
      attrs course_title: String
      validates :course_id, presence: true
    end

    class RemoveCourse < Sequent::Command
      attrs course_id: Integer
      validates :course_id, presence: true
    end
  end
end
