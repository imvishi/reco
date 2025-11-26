class CreateCourseRecords < ActiveRecord::Migration[8.1]
  def change
    Sequent::Support::Database.with_search_path(Sequent.configuration.view_schema_name) do
      create_table :course_records, id: :uuid, primary_key: :aggregate_id do |t|
        t.string :title
        t.bigint :course_id
        t.timestamps
      end
    end
  end
end
