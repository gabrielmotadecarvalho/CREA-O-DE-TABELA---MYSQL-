CREATE DATABASE LocadoraVeiculos;
USE LocadoraVeiculos;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) NOT NULL,
    Telefone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) NOT NULL
);

-- Tabela Veiculo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Modelo VARCHAR(100) NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Ano INT NOT NULL,
    Placa CHAR(7) NOT NULL
);

-- Tabela Aluguel
CREATE TABLE Aluguel (
    idAluguel INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    idVeiculo INT NOT NULL,
    DataInicio DATE NOT NULL,
    DataFim DATE NOT NULL,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    FOREIGN KEY (idVeiculo) REFERENCES Veiculo(idVeiculo)
);

-- Tabela Pagamento
CREATE TABLE Pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    idAluguel INT NOT NULL,
    DataPagamento DATE NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    Status ENUM('pago', 'pendente') NOT NULL,
    FormaPagamento ENUM('cartao', 'pix', 'dinheiro') NOT NULL,
    FOREIGN KEY (idAluguel) REFERENCES Aluguel(idAluguel)
);

-- Tabela Manutencao
CREATE TABLE Manutencao (
    idManutencao INT AUTO_INCREMENT PRIMARY KEY,
    idVeiculo INT NOT NULL,
    Descricao VARCHAR(200) NOT NULL,
    Data DATE NOT NULL,
    Custo DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (idVeiculo) REFERENCES Veiculo(idVeiculo)
);
-- Inserindo Clientes
INSERT INTO Cliente (Nome, CPF, Telefone, Email) VALUES
('João Silva', '12345678901', '11999999999', 'joao@email.com'),
('Maria Oliveira', '23456789012', '21988888888', 'maria@email.com'),
('Carlos Souza', '34567890123', '31977777777', 'carlos@email.com'),
('Ana Pereira', '45678901234', '41966666666', 'ana@email.com');

-- Inserindo Veículos
INSERT INTO Veiculo (Modelo, Marca, Ano, Placa) VALUES
('Civic', 'Honda', 2020, 'ABC1D23'),
('Corolla', 'Toyota', 2021, 'DEF4G56'),
('Onix', 'Chevrolet', 2019, 'HIJ7K89'),
('Gol', 'Volkswagen', 2018, 'LMN0O12');

-- Inserindo Aluguéis
INSERT INTO Aluguel (idCliente, idVeiculo, DataInicio, DataFim) VALUES
(1, 1, '2025-01-10', '2025-01-15'),
(2, 2, '2025-02-01', '2025-02-05'),
(3, 3, '2025-02-10', '2025-02-15'),
(4, 4, '2025-02-20', '2025-02-25'),
(1, 2, '2025-03-01', '2025-03-05'),
(2, 1, '2025-03-10', '2025-03-15');

-- Inserindo Pagamentos
INSERT INTO Pagamento (idAluguel, DataPagamento, Valor, Status, FormaPagamento) VALUES
(1, '2025-01-15', 1500.00, 'pago', 'cartao'),
(2, '2025-02-05', 1200.00, 'pendente', 'pix'),
(3, '2025-02-15', 800.00, 'pago', 'dinheiro'),
(4, '2025-02-25', 600.00, 'pago', 'cartao'),
(5, '2025-03-05', 1300.00, 'pendente', 'dinheiro'),
(6, '2025-03-15', 1400.00, 'pago', 'pix');

-- Inserindo Manutenções
INSERT INTO Manutencao (idVeiculo, Descricao, Data, Custo) VALUES
(1, 'Troca de óleo', '2025-01-05', 200.00),
(2, 'Revisão completa', '2025-01-20', 500.00),
(3, 'Troca de pneus', '2025-02-08', 800.00),
(4, 'Alinhamento e balanceamento', '2025-02-18', 250.00),
(1, 'Troca de bateria', '2025-03-01', 400.00);

SELECT Descricao, Data, Custo
FROM Manutencao;

SELECT SUM(Valor) AS TotalArrecadado
FROM Pagamento
WHERE Status = 'pago';

SELECT V.Modelo, V.Marca, COUNT(A.idAluguel) AS NumeroLocacoes
FROM Veiculo V
JOIN Aluguel A ON V.idVeiculo = A.idVeiculo
GROUP BY V.idVeiculo, V.Modelo, V.Marca
ORDER BY NumeroLocacoes DESC;

SELECT C.Nome, SUM(P.Valor) AS ValorDevido
FROM Cliente C
JOIN Aluguel A ON C.idCliente = A.idCliente
JOIN Pagamento P ON A.idAluguel = P.idAluguel
WHERE P.Status = 'pendente'
GROUP BY C.Nome
ORDER BY C.Nome ASC;