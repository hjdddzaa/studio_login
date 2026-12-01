UPDATE studio_registrations
   SET ticket_url = CONCAT(
       TRIM(TRAILING '/' FROM callback_base_url),
       '/api/internal/studio/tickets/verify?app_id=',
       app_id
   )
 WHERE callback_base_url IS NOT NULL
   AND callback_base_url <> ''
   AND status <> 'DELETED';
