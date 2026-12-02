.LOGON tdpid/etl_user,secret
.SET WIDTH 200
.SET SEPARATOR '|'
.SET ERROROUT STDOUT

DATABASE sales;

SELECT order_id, amount
FROM orders
WHERE amount > 100;

.IF ERRORCODE <> 0 THEN .QUIT 8
.IF ACTIVITYCOUNT = 0 THEN .GOTO no_rows

.EXPORT REPORT FILE = reports/orders.txt
SELECT COUNT(*) FROM orders;
.EXPORT RESET

.IMPORT VARTEXT ',' FILE = data.csv
.REPEAT *
INSERT INTO staging_orders VALUES (1, 2);

.RUN FILE = scripts/post_load.sql

.LABEL no_rows
.LOGOFF
.QUIT 0
