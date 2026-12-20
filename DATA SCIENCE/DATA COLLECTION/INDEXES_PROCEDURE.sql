CREATE DATABASE accounts;

USE accounts;

-- Although the read speed is very much increased but the write operations become very slow.

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    name VARCHAR(50),
    balance DECIMAL(10, 2),
    branch VARCHAR(50)
);

INSERT INTO accounts VALUES
(1, 'Adam', 500.00, 'Mumbai'),
(2, 'Bob', 300.00, 'Delhi'),
(3, 'Charlie', 700.00, 'Bangalore'),
(4, 'David', 1000.00, 'Noida');

SELECT * FROM accounts;

-- Creation of index.
CREATE INDEX idx_branch ON accounts(branch);

-- Shows all the index values.
SHOW INDEX FROM accounts;


-- It is used as normal but it is much faster.
SELECT * FROM accounts
WHERE branch="Mumbai";

-- Creating a multi column index or you can say a composite index.

CREATE INDEX idx2 ON accounts(branch,balance);


DROP INDEX idx_branch ON accounts;


-- Creating a PROCEDURE.

DELIMITER $$

CREATE PROCEDURE check_balance(IN acc_id INT,OUT bal DECIMAL(10,2))
BEGIN
	SELECT balance INTO bal
    FROM accounts
    WHERE account_id=acc_id;
END $$
    
DELIMITER ;

CALL check_balance(3,@balance);

SELECT @balance;

DROP PROCEDURE IF EXISTS check_balance;
