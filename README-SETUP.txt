RealEstateWithZara Property Decisions Calculator

Project
- Supabase project: keliqedqvptetznyamaz
- Project URL: https://keliqedqvptetznyamaz.supabase.co
- Region: us-east-2
- The project is active and the submit-lead Edge Function is deployed (version 5).

Included
- property-options.html: calculator and lead form, connected to the project's publishable key and deployed submit-lead function.
- supabase-setup.sql: reproducible database schema and security setup. Already applied to the live project.

Lead storage and security
- Leads are stored in public.property_leads.
- Calculator inputs/results, contact details, address, situation, contact preference, and lead status are captured.
- RLS is enabled. anon and authenticated roles have no direct access to the lead or rate-limit tables.
- Only the server-side Edge Function uses the service-role credential.
- Public submissions are limited to five per hashed IP per hour; raw IP addresses are not stored.
- The Edge Function only accepts requests from realestatewithzara.com and www.realestatewithzara.com.
- The function saves the lead before attempting email notification.

Email notifications
- Automatic email alerts are configured to go to realestatewithzarai@gmail.com using FormSubmit's AJAX form endpoint.
- The first real form submission will trigger FormSubmit's one-time email activation message. Open that inbox and click its activation link. FormSubmit says it holds submissions until the address is confirmed, then delivers them.
- After activation, future lead submissions are emailed automatically. The lead is also retained in Supabase as a backup.
- Email delivery has not yet been end-to-end tested because the first activation requires the mailbox owner to confirm the address.
- SMS alerts are not configured. A Text Zara button can open the visitor's messaging app, but automatic SMS delivery from the website requires a supported SMS provider.

Dashboard
- A private lead-management dashboard has not yet been built. Leads can currently be reviewed inside Supabase Table Editor, in public.property_leads.
- Do not make the lead table publicly readable.

Publishing
- The updated HTML is a local deliverable. It has not been pushed to the live website or GitHub.
- Replace the existing property-options.html on your website with this file.
- Confirm the buyer/listings navigation destination separately; no unverified portal URL is inserted.
- Have your broker review the final live advertising page and disclosures.

Meta Pixel
- Existing Pixel ID retained: 1621283250039923.
- PageView and successful Lead events are tracked. Lead details and calculator values are not sent to Meta.
