class CourseProjector < Sequent::Projector
  manages_tables CourseRecord

  on Course::Events::CourseCreated do |event|
    create_record(CourseRecord, 
                  { aggregate_id: event.aggregate_id, 
                    course_id: event.course_id,
                    title: event.course_title
                  })
  end

  on Course::Events::CourseUpdated do |event|
    update_all_records(
      CourseRecord,
      event.attributes.slice(:aggregate_id),
      title: event.attributes[:course_title]
    )
  end

  on Course::Events::CourseRemoved do |event|
    delete_all_records(
      CourseRecord,
      event.attributes.slice(:aggregate_id)
    )
  end
end
