module Course
  class CommandHandler < Sequent::CommandHandler
    on Commands::CreateCourse do |command|
      repository.add_aggregate Course.new(command)
    end

    on Commands::UpdateCourse do |command|
      do_with_aggregate(command.aggregate_id, Course) do |course|
        course.update
      end
    end

    on Commands::RemoveCourse do |command|
      do_with_aggregate(command.aggregate_id, Course) do |course|
        course.remove 
      end
    end
  end
end
