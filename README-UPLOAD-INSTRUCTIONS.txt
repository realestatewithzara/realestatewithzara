REALESTATEWITHZARA WEBSITE PACKAGE

FILES
- index.html: homeowner-focused homepage and main navigation
- styles.css: responsive layout, styling, mobile quick actions, and clickable card states
- script.js: mobile menu behavior, image fallback, and current-year footer
- property-options.html: interactive property decision calculator and secure lead form

WHAT WAS UPDATED
- Rewrote the About section entirely in third person and centered the copy on homeowner decisions.
- Added direct links from each homeowner situation to the calculator, with the selected situation prefilled.
- Added direct links from each property option to the relevant calculator section, with the chosen option noted in the inquiry.
- Added clearer homepage navigation, mobile menu behavior, and persistent mobile quick actions.
- Added links to Keller Williams Seven Hills Realty (https://kw7h.com/) and The Chabris Group (https://asktcg.com/).
- Added a graceful initials fallback if zara-black-headshot.jpg is not uploaded.
- Kept the calculator connected to the Supabase submit-lead function configured in the current property-options.html.

PUBLISHING
Upload all five files into the same website folder/root so the relative links work:
index.html, styles.css, script.js, property-options.html, README-UPLOAD-INSTRUCTIONS.txt
If you have the approved portrait image, upload it in the same folder as zara-black-headshot.jpg. The page will show an initials fallback if it is not present.

LEAD FORM STATUS
The calculator form is configured to submit to the Supabase project and Edge Function. Email notification activation through FormSubmit has not been end-to-end verified. Do not assume email delivery until the one-time activation is completed and a real test submission is confirmed in the inbox and Supabase table.

BROKERAGE / BRAND LINKS
Keller Williams Seven Hills Realty: https://kw7h.com/
The Chabris Group: https://asktcg.com/

IMPORTANT
These are updated website files. They are not automatically published to realestatewithzara.com. Publish the files to the website host/repository before testing the live site.
