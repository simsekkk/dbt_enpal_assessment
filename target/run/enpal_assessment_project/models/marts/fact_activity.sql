
      insert into "postgres"."public_pipedrive_analytics"."fact_activity" ("activity_id", "activity_type", "assigned_user", "deal_id", "is_done", "due_timestamp", "synced_at")
    (
        select "activity_id", "activity_type", "assigned_user", "deal_id", "is_done", "due_timestamp", "synced_at"
        from "fact_activity__dbt_tmp223647560820"
    )


  