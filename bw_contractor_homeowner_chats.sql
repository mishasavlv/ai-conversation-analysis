select case when user_roles.roles = 'ROLE_PROVIDER' then 'Conversation between contractor ' || users.username || ' and consumer ' || a.username
	    when user_roles.roles = 'ROLE_CUSTOMER' then 'Conversation between contractor ' || a.username || ' and consumer ' || users.username end as conversation,
case when user_roles.roles = 'ROLE_PROVIDER' then 'Contractor ' || users.username
     when user_roles.roles = 'ROLE_CUSTOMER' then 'Customer ' || users.username end as message_sender,
message.created, message.text
from message
left join users on message.fromid = users.account_id
left join user_roles on users.id = user_roles.user_id
left join (select username, account_id from users) a on message.toid = a.account_id
where users.signup_incoming_channel = 'BW'
order by conversation, message.created;