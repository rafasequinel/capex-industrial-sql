BEGIN TRANSACTION;
CREATE TABLE dim_categorias_macro (
    id_macro INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_macro TEXT NOT NULL UNIQUE
);
INSERT INTO "dim_categorias_macro" VALUES(1,'Desenvolvimento & Qualidade');
INSERT INTO "dim_categorias_macro" VALUES(2,'Embalagem & Expedição');
INSERT INTO "dim_categorias_macro" VALUES(3,'Infraestrutura');
INSERT INTO "dim_categorias_macro" VALUES(4,'Logística & Almoxarifado');
INSERT INTO "dim_categorias_macro" VALUES(5,'Produção - Corte & Costura');
INSERT INTO "dim_categorias_macro" VALUES(6,'Produção - Estofaria');
INSERT INTO "dim_categorias_macro" VALUES(7,'Produção - Estruturas');
CREATE TABLE dim_fornecedores (
    id_fornecedor INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_fornecedor TEXT NOT NULL UNIQUE
);
INSERT INTO "dim_fornecedores" VALUES(1,'Fornecedor 01');
INSERT INTO "dim_fornecedores" VALUES(2,'Fornecedor 02');
INSERT INTO "dim_fornecedores" VALUES(3,'Fornecedor 03');
INSERT INTO "dim_fornecedores" VALUES(4,'Fornecedor 04');
INSERT INTO "dim_fornecedores" VALUES(5,'Fornecedor 05');
INSERT INTO "dim_fornecedores" VALUES(6,'Fornecedor 06');
INSERT INTO "dim_fornecedores" VALUES(7,'Fornecedor 07');
INSERT INTO "dim_fornecedores" VALUES(8,'Fornecedor 08');
INSERT INTO "dim_fornecedores" VALUES(9,'Fornecedor 09');
INSERT INTO "dim_fornecedores" VALUES(10,'Fornecedor 10');
INSERT INTO "dim_fornecedores" VALUES(11,'Fornecedor 11');
INSERT INTO "dim_fornecedores" VALUES(12,'Fornecedor 12');
INSERT INTO "dim_fornecedores" VALUES(13,'Fornecedor 13');
INSERT INTO "dim_fornecedores" VALUES(14,'Fornecedor 14');
INSERT INTO "dim_fornecedores" VALUES(15,'Fornecedor 15');
INSERT INTO "dim_fornecedores" VALUES(16,'Fornecedor 16');
INSERT INTO "dim_fornecedores" VALUES(17,'Fornecedor 17');
INSERT INTO "dim_fornecedores" VALUES(18,'Fornecedor 18');
INSERT INTO "dim_fornecedores" VALUES(19,'Fornecedor 19');
INSERT INTO "dim_fornecedores" VALUES(20,'Fornecedor 20');
INSERT INTO "dim_fornecedores" VALUES(21,'Fornecedor 21');
INSERT INTO "dim_fornecedores" VALUES(22,'Fornecedor 22');
INSERT INTO "dim_fornecedores" VALUES(23,'Fornecedor 23');
INSERT INTO "dim_fornecedores" VALUES(24,'Fornecedor 24');
INSERT INTO "dim_fornecedores" VALUES(25,'Fornecedor 25');
INSERT INTO "dim_fornecedores" VALUES(26,'Fornecedor 26');
INSERT INTO "dim_fornecedores" VALUES(27,'Fornecedor 27');
INSERT INTO "dim_fornecedores" VALUES(28,'Fornecedor 28');
INSERT INTO "dim_fornecedores" VALUES(29,'Fornecedor 29');
INSERT INTO "dim_fornecedores" VALUES(30,'Fornecedor 30');
INSERT INTO "dim_fornecedores" VALUES(31,'Fornecedor 31');
INSERT INTO "dim_fornecedores" VALUES(32,'Fornecedor 32');
INSERT INTO "dim_fornecedores" VALUES(33,'Fornecedor 33');
INSERT INTO "dim_fornecedores" VALUES(34,'Fornecedor 34');
INSERT INTO "dim_fornecedores" VALUES(35,'Fornecedor 35');
INSERT INTO "dim_fornecedores" VALUES(36,'Fornecedor 36');
CREATE TABLE dim_grupos (
    id_grupo INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_grupo TEXT NOT NULL UNIQUE
);
INSERT INTO "dim_grupos" VALUES(1,'Armazenagem');
INSERT INTO "dim_grupos" VALUES(2,'Equipamento');
INSERT INTO "dim_grupos" VALUES(3,'Mobiliario');
INSERT INTO "dim_grupos" VALUES(4,'Serviço');
INSERT INTO "dim_grupos" VALUES(5,'Utilidades');
CREATE TABLE dim_subcategorias (
    id_subcategoria INTEGER PRIMARY KEY AUTOINCREMENT,
    id_macro INTEGER NOT NULL,
    nome_subcategoria TEXT NOT NULL,
    UNIQUE(id_macro, nome_subcategoria),
    FOREIGN KEY (id_macro) REFERENCES dim_categorias_macro(id_macro)
);
INSERT INTO "dim_subcategorias" VALUES(1,1,'Assistencia');
INSERT INTO "dim_subcategorias" VALUES(2,1,'Inspeção de Qualidade');
INSERT INTO "dim_subcategorias" VALUES(3,1,'Linha Piloto');
INSERT INTO "dim_subcategorias" VALUES(4,1,'Prototipia');
INSERT INTO "dim_subcategorias" VALUES(5,2,'Acessórios');
INSERT INTO "dim_subcategorias" VALUES(6,2,'Embalagem');
INSERT INTO "dim_subcategorias" VALUES(7,3,'Ar Comprimido');
INSERT INTO "dim_subcategorias" VALUES(8,3,'Bilbau');
INSERT INTO "dim_subcategorias" VALUES(9,3,'Copa');
INSERT INTO "dim_subcategorias" VALUES(10,3,'Estúdio');
INSERT INTO "dim_subcategorias" VALUES(11,3,'Exaustão');
INSERT INTO "dim_subcategorias" VALUES(12,3,'Manutenção');
INSERT INTO "dim_subcategorias" VALUES(13,3,'Rede de Vacuo');
INSERT INTO "dim_subcategorias" VALUES(14,3,'Sesmt');
INSERT INTO "dim_subcategorias" VALUES(15,3,'Sistema de Cola');
INSERT INTO "dim_subcategorias" VALUES(16,3,'Utilitário');
INSERT INTO "dim_subcategorias" VALUES(17,4,'Acessórios');
INSERT INTO "dim_subcategorias" VALUES(18,4,'Almoxarifado Geral');
INSERT INTO "dim_subcategorias" VALUES(19,4,'Almoxarifado Tecido');
INSERT INTO "dim_subcategorias" VALUES(20,4,'Expedição');
INSERT INTO "dim_subcategorias" VALUES(21,5,'Corte');
INSERT INTO "dim_subcategorias" VALUES(22,5,'Costura');
INSERT INTO "dim_subcategorias" VALUES(23,5,'Mostruario');
INSERT INTO "dim_subcategorias" VALUES(24,5,'Preparação Costura');
INSERT INTO "dim_subcategorias" VALUES(25,6,'Almofada');
INSERT INTO "dim_subcategorias" VALUES(26,6,'Tapeçaria');
INSERT INTO "dim_subcategorias" VALUES(27,7,'Espumação');
INSERT INTO "dim_subcategorias" VALUES(28,7,'Laminação');
INSERT INTO "dim_subcategorias" VALUES(29,7,'Marcenaria');
INSERT INTO "dim_subcategorias" VALUES(30,7,'Montagem');
INSERT INTO "dim_subcategorias" VALUES(31,7,'Pintura');
INSERT INTO "dim_subcategorias" VALUES(32,7,'Preparação');
INSERT INTO "dim_subcategorias" VALUES(33,7,'Tapeçaria');
CREATE TABLE dim_unidades (
    id_unidade INTEGER PRIMARY KEY AUTOINCREMENT,
    sigla TEXT NOT NULL UNIQUE,
    descricao TEXT
);
INSERT INTO "dim_unidades" VALUES(1,'d','Diária (locações de equipamentos e serviços)');
INSERT INTO "dim_unidades" VALUES(2,'hh','Homem-hora (mão de obra técnica)');
INSERT INTO "dim_unidades" VALUES(3,'m','Metro linear (tubulações, canaletas, corrimão)');
INSERT INTO "dim_unidades" VALUES(4,'m²','Metro quadrado (pisos, pinturas, drywall)');
INSERT INTO "dim_unidades" VALUES(5,'un','Unidade (móveis, equipamentos, máquinas)');
INSERT INTO "dim_unidades" VALUES(6,'vb','Verba (serviços globais sem metragem exata)');
INSERT INTO "dim_unidades" VALUES(7,'vg','Viagem (fretes e transportes)');
CREATE TABLE fato_ativos_capex (
    id_ativo TEXT PRIMARY KEY,
    id_subcategoria INTEGER NOT NULL,
    id_grupo INTEGER NOT NULL,
    id_unidade INTEGER NOT NULL,
    id_fornecedor INTEGER,
    nome_item TEXT NOT NULL,
    especificacao TEXT,
    tipo_ativo TEXT NOT NULL,
    status TEXT NOT NULL,
    criticidade TEXT,
    curva_abc TEXT NOT NULL,
    quantidade REAL NOT NULL DEFAULT 0,
    valor_unitario REAL NOT NULL DEFAULT 0,
    valor_total REAL NOT NULL DEFAULT 0,
    lead_time_dias INTEGER,
    numero_pedido TEXT,
    data_limite_entrega TEXT,
    FOREIGN KEY (id_subcategoria) REFERENCES dim_subcategorias(id_subcategoria),
    FOREIGN KEY (id_grupo) REFERENCES dim_grupos(id_grupo),
    FOREIGN KEY (id_unidade) REFERENCES dim_unidades(id_unidade),
    FOREIGN KEY (id_fornecedor) REFERENCES dim_fornecedores(id_fornecedor)
);
INSERT INTO "fato_ativos_capex" VALUES('ACE-001',5,1,5,NULL,'Armário','Insumos e ferramentas','Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-002',5,3,5,NULL,'Carrinho para Peças',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-003',5,3,5,NULL,'Cavalete','Reformar','Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-004',5,3,5,NULL,'Mesa Caixa de Madeira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-005',5,3,5,NULL,'Mesa de Apoio',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-006',5,3,5,NULL,'Mesa Pneumática',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-007',5,3,5,NULL,'Suporte vertical P/ Rolo de TNT','Módulo F2 - sem rodízio','Novo','Em Fabricação','Importante','C',1.0,694.2,694.2,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-008',5,5,5,NULL,'Tambor','2 lixo; 1 toquinho e 1 reciclagem (reforma)','Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ACE-009',5,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',2.0,1130.3,2260.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ACE-010',5,5,5,NULL,'Suporte Vertical P/ Rolo de Isomanta','Módulo F1','Novo','Em Fabricação','Crítico','C',1.0,845.5,845.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-001',25,2,5,NULL,'Balança',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-002',25,1,5,NULL,'Prateleira','Almofada Vestida Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-003',25,3,5,NULL,'Bancada Estofaria','202 x 113 x  90 (reformar)','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-004',25,5,5,NULL,'Caixa Estufador',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-005',25,2,5,NULL,'Calandra',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-006',25,2,5,NULL,'Maquina de Costura','Vivo','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-007',25,2,5,NULL,'Mesa Auxiliar Costura',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-008',25,3,5,NULL,'Mesa de Corte de Tecido','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-009',25,3,5,NULL,'Mesa PC',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-010',25,3,5,NULL,'Mesa PC','Cotado por Paulo','Novo','Não Levar',NULL,'C',1.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-011',25,3,5,NULL,'Mesa Revisão',NULL,'Existente','Não Levar',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-012',25,3,5,NULL,'PC',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-013',25,3,5,NULL,'Tablado Pulmão',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-014',25,2,5,31,'Balança',NULL,'Novo','Em Cotação','Importante','C',2.0,854.0,1708.0,3,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-015',25,3,5,NULL,'Mesa Revisão','Módulo A1 - 2,50mX1,20m','Novo','Em Fabricação','Crítico','C',4.0,890.0,3560.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-016',25,2,5,NULL,'Maquina de Costura','Overlock','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-017',25,5,5,25,'Alimentadora e Abridora de Fibra',NULL,'Novo','Em Cotação','Importante','B',1.0,86900.0,86900.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-018',25,2,5,NULL,'Soprador',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-019',25,2,5,NULL,'Soprador',NULL,'Novo','Estimado','Importante','C',2.0,7500.0,15000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-020',25,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',2.0,1130.3,2260.6,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-021',25,2,5,NULL,'Empilhadeira Manual',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-022',25,2,5,NULL,'Silo Armazenador Misturador',NULL,'Novo','Estimado','Desejável','C',1.0,20000.0,20000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ALM-023',25,2,5,NULL,'Abridora de Fardos','Prosmaq','Novo','Em Cotação','Importante','A',1.0,90500.0,90500.0,80,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-024',25,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',1.0,774.3,774.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('GER-001',18,3,5,NULL,'Bancada Movel','Reformar (Trocar Tampo)','Existente','Inventario',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ALM-025',25,2,5,28,'Balança',NULL,'Novo','Entregue','Crítico','C',1.0,1560.0,1560.0,7,'OC-2026-012','2026-11-01');
INSERT INTO "fato_ativos_capex" VALUES('GER-002',18,1,5,NULL,'Carro Suporte das Bases','Reformar','Existente','Inventario',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-003',18,5,5,10,'Caixa de Plástico','60 x 40 x 22','Novo','Em Cotação','Crítico','C',280.0,28.14,7879.2,40,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-004',18,2,5,1,'Empilhadeira Contrabalançada','Elétrica','Novo','Em Cotação','Importante','A',1.0,294000.0,294000.0,60,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-005',18,4,6,12,'DIFAL','0.63','Novo','Entregue','Crítico','B',1.0,62413.94,62413.94,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('GER-006',18,2,5,1,'Empilhadeira Patolada','Elétrica','Novo','Entregue','Crítico','B',1.0,87000.0,87000.0,7,'OC-2026-014','2026-11-20');
INSERT INTO "fato_ativos_capex" VALUES('GER-007',18,3,5,NULL,'Escada Movel',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-008',18,3,5,NULL,'Escada movel','Levar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-009',18,1,5,NULL,'Estante','Armazenamento de Papelão','Existente','Não Levar',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-010',18,1,5,NULL,'Estante','Ferragens','Existente','Não Levar',NULL,'C',16.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-011',18,1,5,NULL,'Estante','Materiais de Limpeza / Tintas','Existente','Não Levar',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-012',18,1,1,1,'Equipamento de Descarga','Empilhadeira Retrátil','Locação','Entregue','Crítico','B',90.0,290.0,26100.0,NULL,NULL,'2026-10-30');
INSERT INTO "fato_ativos_capex" VALUES('GER-013',18,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',2.0,1130.3,2260.6,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-014',18,4,1,12,'Mão de Obra Sistema de Armazenagem',NULL,'Novo','Entregue','Crítico','B',10.0,2500.0,25000.0,10,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('GER-015',18,3,5,NULL,'Mesa Embalagem','Reformar (Trocar Tampo)','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-016',18,3,5,NULL,'Mesa PC',NULL,'Existente','Não Levar','Desejável','C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-017',18,3,5,NULL,'Mesa PC',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-018',18,1,5,12,'MDF',NULL,'Novo','Em Fabricação','Crítico','C',192.0,81.25,15599.37,50,NULL,'2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('GER-019',18,3,5,NULL,'Mezanino',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-020',18,3,5,NULL,'Mesa PC','Cotado por Paulo','Novo','Não Levar',NULL,'C',1.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('GER-021',18,4,6,12,'Mobilização Sistema de Armazenagem','Frete','Novo','Entregue','Crítico','C',1.0,15000.0,15000.0,40,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('GER-022',18,1,5,12,'Módulo A - Porta Paletes',NULL,'Novo','Entregue','Crítico','B',30.0,2067.67,62030.0,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('GER-023',18,1,5,12,'Módulo B - Porta Paletes',NULL,'Novo','Entregue','Crítico','A',20.0,4753.0,95060.0,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('GER-024',18,3,5,NULL,'PC','Sala de Gestão','Existente','Inventario',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-025',18,1,5,35,'Palete de Plástico',NULL,'Novo','Em Cotação','Crítico','B',300.0,136.47,40942.5,50,NULL,'2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('GER-026',18,1,5,NULL,'Porta Palete','Reformar','Existente','Inventario',NULL,'C',84.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-027',18,1,5,NULL,'Prateleira','Prateleira Material MKT (checar)','Existente','Não Levar',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-028',18,1,5,NULL,'Prateleira Curvos',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-029',18,1,5,NULL,'Prateleira Diversas',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-030',18,1,5,NULL,'Prateleira Etiquetas',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-031',18,1,5,NULL,'Prateleira Fios',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-032',18,1,5,NULL,'Prateleira Tecidos',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-033',18,1,5,NULL,'Prateleira Ziper',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-034',18,1,5,8,'Piso Wall',NULL,'Novo','Entregue','Crítico','B',1.0,30198.72,30198.72,12,'OC-2026-013','2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('GER-035',18,1,5,NULL,'Suporte Base de Cama','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-036',18,1,5,NULL,'Suporte Base  de Sofas','Reformar','Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-037',18,1,5,NULL,'Suporte Bases Sofás',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-038',18,5,5,NULL,'Tambor resíduos',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-039',18,2,5,NULL,'Transpaleteira','Manual','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('GER-040',18,1,5,16,'Rack Empilhavel','2600 x 1800 x 1800 / 2mm','Novo','Entregue','Crítico','B',12.0,5650.0,67800.0,10,'OC-2026-010',NULL);
INSERT INTO "fato_ativos_capex" VALUES('GER-041',18,2,5,1,'Transpaleteira','Elétrica','Novo','Entregue','Crítico','C',1.0,7500.0,7500.0,7,'OC-2026-014','2026-11-20');
INSERT INTO "fato_ativos_capex" VALUES('GER-042',18,2,5,1,'Transpaleteira','Elétrica','Novo','Entregue','Crítico','C',1.0,7500.0,7500.0,7,'OC-2026-004','2026-07-20');
INSERT INTO "fato_ativos_capex" VALUES('GER-043',18,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',5.0,774.3,3871.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-001',19,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',1.0,774.3,774.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-002',19,3,5,NULL,'Balcão Atendimento',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-003',19,1,5,12,'Mezanino',NULL,'Novo','Entregue','Crítico','B',1.0,57100.0,57100.0,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('TEC-004',19,3,5,NULL,'Baú de Inspeção',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-005',19,3,5,NULL,'Baú Rolos',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-006',19,1,5,NULL,'Carrinho para Peças','Reformar','Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-007',19,1,5,NULL,'Carro Transporte Tecido','Com rodizio','Existente','Inventario',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-008',19,3,5,NULL,'Mesa de separação','Módulo A1 - 2,50mX1,20m','Novo','Em Fabricação','Crítico','C',2.0,890.0,1780.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-009',19,3,5,NULL,'Escada Movel Aluminio',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-010',19,3,5,NULL,'Escada Movel Marinheiro',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-011',19,3,5,NULL,'Escada Movel Preta',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-012',19,3,5,NULL,'Gaiolas Fornecido','Medidas diferentes','Existente','Inventario',NULL,'C',11.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-013',19,1,6,12,'DIFAL','0.23','Novo','Entregue','Crítico','C',1.0,22786.04,22786.04,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('TEC-014',19,3,5,NULL,'Mesa de Conferência',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-015',19,3,5,26,'Mesa de Corte','Reformar','Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-016',19,3,5,NULL,'Mesa PC',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-017',19,1,5,12,'MDF',NULL,'Novo','Em Fabricação','Crítico','C',248.0,81.25,20149.18,50,NULL,'2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('TEC-018',19,3,5,NULL,'Mesa PC','Cotado por Paulo','Novo','Não Levar',NULL,'C',4.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-019',19,3,5,NULL,'PC','Sala de Gestão','Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-020',19,1,5,NULL,'Prateleira',NULL,'Existente','Não Levar',NULL,'C',192.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-021',19,3,5,NULL,'Púlpito',NULL,'Novo','Estimado','Importante','C',2.0,500.0,1000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-022',19,3,5,NULL,'Revisora',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-023',19,2,5,5,'Revisora',NULL,'Novo','Em Cotação','Desejável','A',1.0,102000.0,102000.0,90,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-024',19,5,5,NULL,'Tambor resíduos','Reformar','Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-025',19,1,5,NULL,'Rack de Tecido',NULL,'Existente','Inventario',NULL,'C',7.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TEC-026',19,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',2.0,1130.3,2260.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TEC-027',19,1,5,12,'Módulo C - Pota Paletes',NULL,'Novo','Entregue','Crítico','A',31.0,4470.65,138590.0,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('AR -001',7,5,5,34,'Compressor de Ar + Filtro de Linha',NULL,'Novo','Entregue','Crítico','A',1.0,185000.0,185000.0,30,'OC-2026-002','2026-09-25');
INSERT INTO "fato_ativos_capex" VALUES('AR -002',7,5,6,11,'Frete Compressor de Ar','Frete','Serviço','Entregue','Crítico','C',1.0,2990.39,2990.39,1,'OC-2026-002','2026-09-25');
INSERT INTO "fato_ativos_capex" VALUES('AR -003',7,5,5,34,'Mão de Obra Ar Comprimido',NULL,'Serviço','Entregue','Crítico','A',15.0,6255.67,93835.0,15,'OC-2026-003','2026-09-25');
INSERT INTO "fato_ativos_capex" VALUES('AR -004',7,5,5,34,'Material PPR',NULL,'Novo','Entregue','Crítico','A',1.0,546515.0,546515.0,30,'OC-2026-003','2026-09-25');
INSERT INTO "fato_ativos_capex" VALUES('AR -005',7,5,6,30,'Mobilização Compressor de Ar','Frete','Serviço','Entregue','Crítico','C',1.0,500.0,500.0,1,'OC-2026-003','2026-09-25');
INSERT INTO "fato_ativos_capex" VALUES('AR -006',7,5,5,31,'Material Complementar de Pontos de Ar',NULL,'Novo','Entregue','Crítico','B',1.0,38442.0,38442.0,10,NULL,'2026-10-30');
INSERT INTO "fato_ativos_capex" VALUES('ASS-001',1,3,5,NULL,'Mesa Pneumática',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ASS-002',1,5,5,NULL,'Tambor resíduos',NULL,'Existente','Não Levar',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ASS-003',1,3,5,NULL,'Mesa PC','Cotado por Paulo','Novo','Não Levar',NULL,'C',3.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('BIL-001',8,1,5,NULL,'Armário',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('BIL-002',8,3,5,NULL,'Estante',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('BIL-003',8,3,5,NULL,'Mesa',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('BIL-004',8,3,5,NULL,'Poltrona',NULL,'Existente','Inventario',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('BIL-005',8,3,5,NULL,'Televisão',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-001',9,3,5,NULL,'Bancada',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-002',9,3,5,NULL,'Bancada de comida',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-003',9,3,5,NULL,'Cafeteira',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-004',9,3,5,NULL,'Geladeira',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-005',9,3,5,NULL,'Microondas',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COP-006',9,3,5,NULL,'Prateleira',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-001',21,2,5,32,'Bordadeira','Pantografica','Novo','Estimado','Desejável','A',1.0,180000.0,180000.0,60,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-002',21,5,5,NULL,'Caixa de Feira',NULL,'Existente','Inventario',NULL,'C',200.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ASS-004',1,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',3.0,774.3,2322.9,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ASS-005',1,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',2.0,1130.3,2260.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COR-003',21,5,5,NULL,'Caixa para Resíduos de Corte',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-004',21,3,5,NULL,'Carrinho Tubete',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-005',21,2,5,NULL,'CNC Gerber','Corte','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-006',21,2,5,NULL,'CNC Zund','Corte','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-007',21,5,5,NULL,'Caixa para Resíduos de Corte','Módulo E2 - 0,80x1,00m','Novo','Em Fabricação','Crítico','C',4.0,934.5,3738.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COR-008',21,1,5,NULL,'Gabaritos',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-009',21,5,5,NULL,'Lixeira','Reformar','Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-010',21,3,5,NULL,'Mesa Corte Maior','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-011',21,3,5,NULL,'Mesa de Corte Menor','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-012',21,3,5,NULL,'Mesa de Enfesto Geber','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-013',21,3,5,NULL,'Mesa Separação de Tecido Geber','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-014',21,3,5,NULL,'Mesa Separação de Tecido Zund','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-015',21,1,5,NULL,'Prateleira P tecido cortado','reutilizar almox tecido','Novo','Estimado','Importante','C',8.0,2000.0,16000.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-016',21,1,5,NULL,'Suporte para Gabarito','Módulo B2','Novo','Em Fabricação','Crítico','C',3.0,640.8,1922.4,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COR-017',21,3,5,NULL,'Bancada de Colagem','Módulo A2 - 4,00mX1,50m','Novo','Em Fabricação','Crítico','C',1.0,1388.4,1388.4,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COR-018',21,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',2.0,774.3,1548.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COR-019',21,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Cotação','Crítico','C',1.0,1130.3,1130.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COS-001',22,2,5,NULL,'Maquina de Costura','Separar por tipo de maquina','Existente','Inventario',NULL,'C',31.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-002',22,3,5,NULL,'Mesa Auxiliar','Reformar','Existente','Inventario',NULL,'C',63.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-003',22,3,5,NULL,'Mesa Liderança',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-004',22,3,5,NULL,'Mesa Revisão de Tecidos','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-005',22,3,5,NULL,'Mesa Separação de Tecido','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-006',22,3,5,NULL,'PC',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-007',22,1,5,NULL,'Prateleira',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-008',22,3,5,NULL,'Prateleira Tecidos Prontos',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COS-009',22,3,5,NULL,'Prateleira para tecidos Prontos','Avaliar Utilizar do Almox de Tecido','Existente','Inventario',NULL,'C',8.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('COR-020',21,3,5,NULL,'Suporte para Rolo Plumante','Módulo B1','Novo','Em Fabricação','Crítico','C',1.0,596.3,596.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COS-010',22,1,5,NULL,'Armário para Aviamentos',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-001',6,1,5,NULL,'Armário Caixa de MDF',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-002',6,1,5,NULL,'Armário Caixa de Papelão',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-003',6,1,5,NULL,'Armário de Ferramentas',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-004',6,2,5,NULL,'Balança',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-005',6,3,5,NULL,'Bancada Montagem',NULL,'Existente','Inventario','Importante','C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-006',6,5,5,NULL,'Lixeira','Caixa de papelão','Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-007',6,2,5,NULL,'Carrinho trilho',NULL,'Existente','Inventario',NULL,'C',8.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-008',6,3,5,NULL,'Cavalete Poltronas','Reformar','Existente','Inventario',NULL,'C',8.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-009',6,5,5,NULL,'Carrinho para Caixa de Madeira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-010',6,1,5,NULL,'Estrutura para Caixa de Papelão','Estrutura de madeira','Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-011',6,3,5,NULL,'Estrutura para cascão','Estrutura de madeira','Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-012',6,1,5,NULL,'Suporte para Rolos','Fixo no Chão','Novo','Estimado','Crítico','C',2.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-013',6,2,5,NULL,'Impressora',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-014',6,5,5,NULL,'Suporte Vertical P/ Rolo de Isomanta','Módulo F1','Novo','Em Fabricação','Crítico','C',5.0,845.5,4227.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-015',6,3,5,NULL,'Mesa Acessórios',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-016',6,3,5,NULL,'Mesa Caixa de Madeira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-017',6,3,5,NULL,'Mesa de Apoio',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-018',6,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',6.0,1130.3,6781.8,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-019',6,5,5,NULL,'Mesa de separação','Módulo A1 - 2,50mX1,20m Pé/base (Tapeçar tampa) + caixa madeira','Novo','Em Fabricação','Crítico','C',2.0,890.0,1780.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-020',6,3,5,NULL,'Mesa Pneumática',NULL,'Novo','Em Cotação','Importante','C',1.0,8000.0,8000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-021',6,3,5,NULL,'PC',NULL,'Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-022',6,3,5,NULL,'Prateleira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-023',6,3,5,NULL,'Prateleira Insumos',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-024',6,1,5,NULL,'Prateleira para armazenamento de faces','Módulo C2','Novo','Em Fabricação','Importante','C',1.0,2803.5,2803.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-025',6,3,5,NULL,'Mesa PC','Cotado por Paulo','Novo','Não Levar',NULL,'C',4.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-026',6,3,5,NULL,'Suporte de rolo',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-027',6,3,5,NULL,'Suporte isomanta',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-028',6,5,5,NULL,'Tambor estoque','Para caixa de madeira','Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-029',6,5,5,NULL,'Tambor resíduos',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-030',6,2,3,NULL,'Trilho',NULL,'Existente','Inventario',NULL,'C',10.2,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EMB-031',6,5,5,NULL,'Rack para Caixa de Papelão','Módulo C1','Novo','Em Fabricação','Crítico','C',3.0,3115.0,9345.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EMB-032',6,2,3,NULL,'Trilho','32m por 16mm barra maçissa','Novo','Entregue','Crítico','C',16.0,50.0,800.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ESP-001',27,3,5,NULL,'Bancada Colagem Espumas','Reformar','Existente','Inventario',NULL,'C',16.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ESP-002',27,3,5,NULL,'Bancada Colagem Espumas','Pneumática','Novo','Em Cotação','Desejável','A',16.0,16500.0,264000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ESP-003',27,5,5,NULL,'Lixeira','Reformar','Existente','Não Levar',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ESP-004',27,1,5,NULL,'Prateleira Espumas',NULL,'Existente','Não Levar',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ESP-005',27,1,5,NULL,'Prateleira Espumas','Módulo D1','Novo','Em Fabricação','Importante','C',13.0,1771.1,23024.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ESP-006',27,3,5,NULL,'Tablado Pulmão',NULL,'Existente','Não Levar',NULL,'C',12.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ESP-007',27,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Cotação','Crítico','C',13.0,1130.3,14693.9,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('ESP-008',27,3,5,NULL,'Suporte para Rolo Plumante','Módulo B1','Novo','Em Fabricação','Crítico','C',13.0,596.3,7751.9,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('UTI-001',16,4,1,18,'Aluguel PTA','Altura de 12M','Locação','Entregue','Crítico','B',90.0,306.66,27599.4,1,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-001',11,5,5,15,'Caçamba','0.60m³','Novo','Entregue','Crítico','C',2.0,3450.0,6900.0,20,'OC-2026-008','2026-10-01');
INSERT INTO "fato_ativos_capex" VALUES('EXA-002',11,5,5,7,'Container de Resíduos','Comodato','Novo','Entregue','Crítico','C',2.0,0.0,0.0,10,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-003',11,4,7,1,'Frete caminhões',NULL,'Serviço','Entregue','Crítico','B',5.0,7900.0,39500.0,1,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-004',11,4,6,15,'Frete Caçambas','Frete','Novo','Entregue','Crítico','C',2.0,666.66,1333.32,20,'OC-2026-008','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-005',11,4,1,13,'Hospedagem e Alimentação','2 Técnicos da Brandt','Locação','Entregue','Crítico','C',30.0,346.67,10399.99,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-006',11,5,5,9,'Infraestrutura','Bases / Cabos / Auxiliares','Novo','Em Cotação','Crítico','B',1.0,30000.0,30000.0,6,NULL,'2026-11-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-007',11,5,1,27,'Mão de Obra Painel Elétrico','Serviço de Mão de Obra','Serviço','Entregue','Crítico','B',15.0,2264.89,33973.33,60,'OC-2026-006','2026-10-17');
INSERT INTO "fato_ativos_capex" VALUES('EXA-008',11,5,5,27,'Painel Elétrico','Com inversor de Frequência','Novo','Entregue','Crítico','A',1.0,117010.87,117010.87,60,'OC-2026-005','2026-10-17');
INSERT INTO "fato_ativos_capex" VALUES('EXA-009',11,5,5,NULL,'Sistema de Exaustão','Futuro Sistema 03','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-010',11,5,5,6,'Sistema',NULL,'Novo','Entregue','Crítico','A',1.0,1050000.0,1050000.0,60,'OC-2026-007','2026-11-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-011',11,5,3,21,'Tubo Flexivel PU 101mm','4 Polegadas','Novo','Entregue','Crítico','C',34.0,68.88,2341.95,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-012',11,5,3,21,'Tubo Flexivel PU 203mm','8 Polegadas','Novo','Entregue','Crítico','C',9.0,130.25,1172.25,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-013',11,5,3,21,'Tubo Flexivel PU 152mm','6 Polegadas','Novo','Entregue','Crítico','C',10.0,105.81,1058.1,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-001',20,5,5,NULL,'Caixa Estoque de Plástico',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-014',11,5,3,21,'Tubo Flexivel PU 305mm','12 Polegadas','Novo','Entregue','Crítico','C',6.0,203.8,1222.8,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-002',20,2,5,1,'Empilhadeira Patolada','Elétrica','Novo','Em Cotação','Importante','B',1.0,87900.0,87900.0,60,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-003',20,3,5,NULL,'Mesa de Apoio',NULL,'Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-004',20,3,5,NULL,'Mesa PC',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-015',11,5,3,21,'Tubo Flexivel PU 254mm','10 Polegadas','Novo','Entregue','Crítico','C',2.0,177.39,354.78,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXA-016',11,5,3,21,'Tubo Flexivel PU 305mm','12 Polegadas','Novo','Entregue','Crítico','C',2.0,203.8,407.6,20,'OC-2026-011','2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-005',20,1,6,12,'DIFAL','0.14','Novo','Entregue','Crítico','C',1.0,14523.23,14523.23,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('EXP-006',20,3,5,NULL,'Prateleira de apoio',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-007',20,3,5,NULL,'Prateleira pés e bases',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('EXP-008',20,2,6,30,'Mobilização Niveladora de Doca',NULL,'Serviço','Entregue','Crítico','C',1.0,500.0,500.0,1,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EXP-009',20,1,5,12,'Módulo D - Pota Paletes',NULL,'Novo','Entregue','Crítico','A',76.0,2043.03,155270.0,75,'OC-2026-009','2026-12-21');
INSERT INTO "fato_ativos_capex" VALUES('LAM-001',28,2,5,NULL,'CNC Horizontal',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-002',28,2,5,NULL,'Laminadora Manual',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-003',28,2,5,NULL,'CNC Zund',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-004',28,2,5,NULL,'CNC Vertical',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-005',28,3,5,NULL,'Tarugo',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-006',28,3,5,NULL,'Bancada de Colagem',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-007',28,2,5,NULL,'Tulipa Ralador',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-008',28,3,5,NULL,'Prateleira',NULL,'Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-009',28,3,5,NULL,'Baú Estocagem',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-010',28,3,5,NULL,'PC',NULL,'Existente','Inventario',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-011',28,3,5,NULL,'Gabarito',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-012',28,3,5,NULL,'Carrinho para Peças',NULL,'Existente','Inventario',NULL,'C',12.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-013',28,2,5,NULL,'Maquina de Corte de Tecido',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-014',28,2,5,NULL,'Calandra',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-015',28,1,5,NULL,'Armário',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-016',28,3,5,NULL,'Lixeira','Reformar','Existente','Inventario',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-017',28,2,5,NULL,'Prenssa de Espumas',NULL,'Novo','Estimado','Importante','B',1.0,25000.0,25000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EXP-010',20,2,5,22,'Niveladora de Doca','Aguardando Instalação','Novo','Entregue','Crítico','B',6.0,14300.0,85800.0,20,'OC-2026-001','2026-09-30');
INSERT INTO "fato_ativos_capex" VALUES('EXP-011',20,2,5,1,'Transpaleteira','Elétrica','Novo','Entregue','Crítico','C',1.0,7500.0,7500.0,7,'OC-2026-014','2026-09-15');
INSERT INTO "fato_ativos_capex" VALUES('LAM-018',28,3,5,NULL,'Bancada de Colagem','Módulo A2 - 4,00mX1,50m','Novo','Em Fabricação','Crítico','C',6.0,1388.4,8330.4,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LAM-019',28,3,5,NULL,'Suporte para Rolo Plumante','Módulo B1','Novo','Em Fabricação','Crítico','C',4.0,596.3,2385.2,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LAM-020',28,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',6.0,774.3,4645.8,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LAM-021',28,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',7.0,1130.3,7912.1,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LAM-022',28,1,5,NULL,'Mezanino',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-023',28,1,5,NULL,'Plataforma Mantas de Espuma - separação','Módulo H2 - 2,60x2,00m','Novo','Em Fabricação','Crítico','C',6.0,1068.0,6408.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LIN-001',3,1,5,NULL,'Armário de Estoque',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LAM-024',28,3,5,NULL,'Mesa de Separação','Módulo A1 - 2,50mX1,20m','Novo','Em Fabricação','Crítico','C',5.0,890.0,4450.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LAM-025',28,3,5,NULL,'Plataforma Mantas de Espuma - buffer','Módulo H1 - 5,10x2,00m','Novo','Em Fabricação','Crítico','C',8.0,1157.0,9256.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LIN-002',3,3,5,NULL,'Mesa',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LIN-003',3,3,5,NULL,'Mesa Pneumática',NULL,'Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAN-001',12,1,5,NULL,'Armário de Estoque','Costura (Manutenção)','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAN-002',12,1,5,NULL,'Prateleira Metálica',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAN-003',12,5,5,NULL,'Bancada Técnica',NULL,'Existente','Inventario',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('LIN-004',3,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',1.0,774.3,774.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LIN-005',3,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',4.0,1130.3,4521.2,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MAN-004',12,1,5,NULL,'Armário','EPI e Uniforme','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAN-005',12,1,5,NULL,'Prateleira',NULL,'Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAN-006',12,1,5,NULL,'Kit Estante','Com 10 Cestos','Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-001',29,2,5,NULL,'Otimizadora',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-002',29,3,5,NULL,'Balcão de Separação',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-003',29,3,5,NULL,'Carrinho para Peças',NULL,'Existente','Inventario',NULL,'C',20.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-004',29,5,5,NULL,'Tambor resíduos','Reformar (Pintura)','Existente','Inventario',NULL,'C',32.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-005',29,3,5,NULL,'Televisão','52 Pol','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-006',29,2,5,NULL,'Seccionadora',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-007',29,2,5,NULL,'Destopadeira','Manual','Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-008',29,2,5,NULL,'Serra Fita',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-009',29,5,5,NULL,'Caixa de Feira',NULL,'Existente','Não Levar',NULL,'C',12.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-010',29,1,5,NULL,'Armário',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-011',29,5,5,NULL,'Caçamba',NULL,'Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-012',29,3,5,NULL,'Pallet','PBR','Existente','Não Levar',NULL,'C',16.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-013',29,2,5,NULL,'Destopadeira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-014',29,2,5,NULL,'Esquadrejadeira',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-015',29,3,5,NULL,'Gabarito',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-016',29,2,5,1,'Transpaleteira','Elétrica','Novo','Entregue','Crítico','C',1.0,7500.0,7500.0,7,'OC-2026-004','2026-07-20');
INSERT INTO "fato_ativos_capex" VALUES('MAR-017',29,3,5,NULL,'Mesa de Separação','Módulo A1 - 2,50mX1,20m','Novo','Em Fabricação','Crítico','C',21.0,890.0,18690.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('LIN-006',3,2,5,NULL,'Destopadeira','Curta','Novo','Em Cotação','Importante','A',1.0,100000.0,100000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-001',30,1,5,NULL,'Armário',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-018',29,5,5,15,'Caçamba','0.60m³','Novo','Entregue','Crítico','C',4.0,3450.0,13800.0,20,'OC-2026-008','2026-10-01');
INSERT INTO "fato_ativos_capex" VALUES('MON-002',30,3,5,NULL,'Bancada de Montagem',NULL,'Existente','Não Levar',NULL,'C',18.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-003',30,3,5,NULL,'Bancada de Montagem Pneumática','Reformar','Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-004',30,3,5,NULL,'Bancada de Montagem Pneumática','Desenvolver Interno','Novo','Em Cotação','Importante','A',17.0,8000.0,136000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-005',30,5,5,NULL,'Caixa de Feira',NULL,'Existente','Não Levar',NULL,'C',42.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-006',30,1,5,NULL,'Carrinho para Peças','Recontar','Existente','Inventario',NULL,'C',15.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-019',29,2,5,NULL,'Destopadeira','Longa','Novo','Em Cotação','Importante','B',1.0,77000.0,77000.0,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MAR-020',29,1,5,NULL,'Suporte para Gabarito','Módulo B2','Novo','Em Fabricação','Crítico','C',6.0,640.8,3844.8,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-007',30,3,5,NULL,'Mesa Auxiliar',NULL,'Existente','Não Levar',NULL,'C',8.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-008',30,3,5,NULL,'Mesa Componentes',NULL,'Existente','Não Levar',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-009',30,2,5,NULL,'Percintadeira',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-010',30,2,5,23,'Percintadeira',NULL,'Novo','Em Cotação','Desejável','A',2.0,68000.0,136000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-011',30,2,5,NULL,'Percintadeira',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-012',30,3,5,NULL,'Prateleira',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-013',30,1,5,NULL,'Estrutura P armazenagem de toquinho','Módulo G1','Novo','Em Fabricação','Crítico','C',8.0,1250.45,10003.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-014',30,3,5,NULL,'Tablado Pulmão',NULL,'Existente','Não Levar',NULL,'C',12.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-015',30,5,5,NULL,'Tambor resíduos',NULL,'Existente','Não Levar',NULL,'C',10.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-016',30,1,5,NULL,'Vassouras',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-001',23,2,5,NULL,'Cortador de Amostras','Walter Porteiro','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-002',23,2,5,NULL,'Furadeira Mostruario',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-003',23,2,5,NULL,'Maquina de Costura','Maqui / Caleffi','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-004',23,3,5,NULL,'Mesa','2,58 x  1,37 x 92','Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-005',23,3,5,NULL,'Mesa','2,35 x 1,37 x 93','Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-006',23,3,5,NULL,'Mesa Mostruarios',NULL,'Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MOS-007',23,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',1.0,774.3,774.3,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('MON-017',30,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Cotação','Crítico','C',8.0,774.3,6194.4,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('MON-018',30,1,5,24,'Estante em Aço Monta Carga Dark','Código: 40397','Novo','Em Fabricação','Crítico','C',2.0,2000.0,4000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRE-001',32,3,5,NULL,'Bancada de Colagem',NULL,'Existente','Inventario',NULL,'C',15.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRE-002',32,3,5,NULL,'Lixeira','Reformar','Existente','Inventario',NULL,'C',6.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRE-003',32,3,5,NULL,'Mesa Auxiliar',NULL,'Existente','Inventario',NULL,'C',4.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRE-004',32,3,5,NULL,'Tablado Pulmão',NULL,'Existente','Inventario',NULL,'C',12.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-001',24,3,5,NULL,'Botão',NULL,'Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-002',24,2,5,NULL,'Maquina de Costura','Mesa Separação de Tecido','Existente','Inventario',NULL,'C',16.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-003',24,2,5,NULL,'Mesa Auxiliar Costura','Reformar','Existente','Inventario',NULL,'C',17.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-004',24,3,5,NULL,'Mesa Separação de Tecido','Reformar','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-005',24,3,5,NULL,'Mesa Seperação de Tecido','Reformar','Existente','Inventario',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PIN-001',31,2,5,33,'Cabine de Lixação','CL-080','Novo','Em Fabricação','Crítico','A',1.0,136000.0,133500.0,50,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-001',4,1,5,NULL,'Armário de Estoque',NULL,'Existente','Não Levar',NULL,'C',2.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PIN-002',31,2,5,33,'Fechamento das Sala do Setor de Pintura','PSI-35BK','Novo','Em Fabricação','Crítico','A',1.0,113000.0,113000.0,50,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-002',4,3,5,NULL,'Bancada','Bancada com tampa Branca','Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-003',4,3,5,NULL,'Bancada','Bancada inteira Preta','Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-004',4,3,5,NULL,'Cavalete de peças',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-005',4,3,5,NULL,'Expositor de Rolos',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-006',4,3,5,NULL,'Frigobar',NULL,'Existente','Não Levar',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PIN-003',31,4,5,33,'Serviço de Instalação da Pintura',NULL,'Novo','Em Fabricação','Crítico','B',1.0,27000.0,27000.0,10,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-007',4,2,5,NULL,'Maquina de Costura',NULL,'Existente','Inventario',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-008',4,3,5,NULL,'Mesa Pneumática',NULL,'Existente','Inventario',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-009',4,1,5,NULL,'Prateleira para Gabaritos e Tecidos','Utilizar do Almox de Tecidos','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRO-010',4,3,5,NULL,'Suporte de Gabaritos',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PIN-004',31,2,5,33,'Cabine de Lixação','CL-8DM - 4000','Novo','Em Fabricação','Crítico','A',1.0,136000.0,136000.0,50,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PIN-005',31,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',3.0,774.3,2322.9,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PIN-006',31,2,5,33,'Dutos saída',NULL,'Novo','Em Cotação','Crítico','B',1.0,35000.0,35000.0,50,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('PRC-006',24,1,5,NULL,'Suporte para Gabarito','Módulo B2','Novo','Em Fabricação','Crítico','C',1.0,640.8,640.8,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRO-011',4,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',2.0,774.3,1548.6,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRO-012',4,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Fabricação','Crítico','C',3.0,1130.3,3390.9,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRO-013',4,1,5,2,'Suporte para Rolos','Fixo no Chão','Novo','Estimado','Crítico','C',2.0,0.0,0.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRO-014',4,1,5,NULL,'Suporte para Gabarito','Módulo B2','Novo','Em Fabricação','Crítico','C',3.0,640.8,1922.4,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('RED-001',13,2,5,NULL,'Rede de Vacuo',NULL,'Novo','Estimado','Importante','A',1.0,130000.0,130000.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TAP-001',33,1,5,NULL,'Armário',NULL,'Existente','Não Levar',NULL,'C',3.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('SIS-001',15,5,5,34,'Infraestrutura',NULL,'Novo','Entregue','Crítico','B',1.0,50987.55,50987.55,40,NULL,'2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('SIS-002',15,4,2,34,'Mão de Obra Sistema de Cola',NULL,'Serviço','Entregue','Crítico','C',15.0,1160.0,17400.0,40,NULL,'2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('TAP-002',33,3,5,NULL,'Bancada de Tapeçaria Pneumática',NULL,'Existente','Inventario',NULL,'C',29.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-003',33,3,5,NULL,'Escada','5 pés','Existente','Inventario',NULL,'C',1.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('SIS-003',15,4,6,34,'Mobilização e Entrega Técnica',NULL,'Serviço','Entregue','Crítico','C',1.0,3348.0,3348.0,40,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-004',33,3,5,NULL,'Ferragens',NULL,'Existente','Não Levar',NULL,'C',7.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('SIS-004',15,2,5,19,'Bomba de Diafragma','Melhoria','Serviço','Em Fabricação','Crítico','C',1.0,3600.0,3600.0,10,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-005',33,3,5,NULL,'Mesa Auxiliar',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('SIS-005',15,5,5,17,'Tubos e Conexões',NULL,'Novo','Entregue','Crítico','C',1.0,23051.44,23051.44,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-006',33,3,5,NULL,'Tablado',NULL,'Existente','Não Levar',NULL,'C',5.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('SIS-006',15,1,5,36,'Palete de Contenção',NULL,'Novo','Em Cotação','Crítico','C',4.0,1971.97,7887.88,50,'OC-2026-015','2026-10-31');
INSERT INTO "fato_ativos_capex" VALUES('TAP-007',33,5,5,NULL,'Tambor resíduos',NULL,'Existente','Não Levar',NULL,'C',9.0,0.0,0.0,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-008',26,3,5,NULL,'Suporte Vertical P/ Rolo de TNT','Módulo F2 - sem rodízio','Novo','Em Fabricação','Importante','C',12.0,694.2,8330.4,0,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-009',33,2,3,NULL,'Esteira Rolete',NULL,'Novo','Em Fabricação','Crítico','C',3.0,1500.0,4500.0,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-010',33,5,5,NULL,'Lixeira Média','Módulo E1 - 1,00x1,00m','Novo','Em Cotação','Crítico','C',7.0,1130.3,7912.1,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TAP-011',33,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Cotação','Crítico','C',9.0,774.3,6968.7,30,NULL,'2026-12-18');
INSERT INTO "fato_ativos_capex" VALUES('TAP-012',33,1,5,12,'Porta Paletes E / F / F1','Armazenagem Pé e Base Desenv.','Novo','Em Fabricação','Crítico','B',1.0,35155.1,35155.1,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('TAP-013',33,1,4,14,'Tablado Plástico',NULL,'Novo','Entregue','Crítico','C',63.0,158.73,10000.0,15,NULL,'2026-11-20');
INSERT INTO "fato_ativos_capex" VALUES('TEC-028',19,1,5,NULL,'Tubo de PVC','304,8x8,0x1300','Novo','Em Cotação','Importante','C',100.0,64.64,6464.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('UTI-002',16,4,1,1,'Empilhadeira Contrabalançada','Mobilização','Novo','Entregue','Crítico','B',90.0,290.0,26100.0,1,NULL,'2026-10-20');
INSERT INTO "fato_ativos_capex" VALUES('UTI-003',16,4,1,1,'Munck','Mobilização','Novo','Entregue','Crítico','C',11.0,1900.0,20900.0,1,NULL,'2026-10-21');
INSERT INTO "fato_ativos_capex" VALUES('UTI-004',16,4,1,3,'Caminhão Aberto','Mobilização','Novo','Entregue','Crítico','B',30.0,866.67,26000.0,1,NULL,'2026-12-14');
INSERT INTO "fato_ativos_capex" VALUES('MAN-007',12,3,5,24,'Estante Monta Carga','Código 40397','Novo','Em Fabricação','Crítico','C',15.0,694.82,10422.24,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('EMB-033',6,3,5,24,'Bin nº05','Código 42003','Novo','Em Fabricação','Crítico','C',22.0,2.7,59.4,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('LIN-007',3,3,5,24,'Bin nº05',NULL,'Novo','Em Fabricação','Crítico','C',8.0,2.7,21.6,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MON-019',30,3,5,24,'Bin nº05',NULL,'Novo','Em Fabricação','Crítico','C',96.0,2.7,259.2,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('PRE-005',32,3,5,24,'Bin nº05',NULL,'Novo','Em Fabricação','Crítico','C',64.0,2.7,172.8,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('TAP-014',33,3,5,24,'Bin nº05',NULL,'Novo','Em Fabricação','Crítico','C',26.0,2.7,70.2,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MAN-008',12,3,5,24,'Kit Estante Cestos',NULL,'Novo','Em Fabricação','Crítico','C',2.0,462.9,925.81,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('GER-044',18,3,5,24,'Rack Para Computador Aberto','Código 91017','Novo','Em Fabricação','Crítico','C',3.0,834.61,2503.83,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('COS-011',22,3,5,24,'Rack Para Computador Aberto',NULL,'Novo','Em Fabricação','Crítico','C',1.0,834.61,834.61,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('EXP-012',20,3,5,24,'Rack Para Computador Aberto',NULL,'Novo','Em Fabricação','Crítico','C',1.0,834.61,834.61,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('LAM-026',28,3,5,24,'Rack Para Computador Aberto',NULL,'Novo','Em Fabricação','Crítico','C',4.0,834.61,3338.44,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MOS-008',23,3,5,24,'Rack Para Computador Aberto',NULL,'Novo','Em Fabricação','Crítico','C',1.0,834.61,834.61,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('ASS-006',1,3,5,24,'Carro para ferramentas com 2 gavetas','Código 91023','Novo','Em Fabricação','Crítico','C',2.0,1094.11,2188.23,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('ACE-011',5,3,5,24,'Carro para ferramentas com 2 gavetas',NULL,'Novo','Em Fabricação','Crítico','C',1.0,1094.11,1094.11,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('LIN-008',3,3,5,24,'Carro para ferramentas com 2 gavetas',NULL,'Novo','Em Fabricação','Crítico','C',1.0,1094.11,1094.11,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MON-020',30,3,5,24,'Carro para ferramentas com 2 gavetas',NULL,'Novo','Em Fabricação','Crítico','C',13.0,1094.11,14223.48,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('PRO-015',4,3,5,24,'Carro para ferramentas com 2 gavetas',NULL,'Novo','Em Fabricação','Crítico','C',6.0,1094.11,6564.68,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('TAP-015',33,3,5,24,'Carro para ferramentas com 2 gavetas',NULL,'Novo','Em Fabricação','Crítico','C',13.0,1094.11,14223.48,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('EMB-034',6,3,5,24,'Carro Para Ferramentas com Bandeja','Código 91029','Novo','Em Fabricação','Crítico','C',5.0,564.39,2821.95,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('ESP-009',27,3,5,24,'Carro Para Ferramentas com Bandeja',NULL,'Novo','Em Fabricação','Crítico','C',12.0,564.39,6772.68,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('LIN-009',3,3,5,24,'Carro Para Ferramentas com Bandeja',NULL,'Novo','Em Fabricação','Crítico','C',2.0,564.39,1128.78,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MON-021',30,3,5,24,'Carro Para Ferramentas com Bandeja',NULL,'Novo','Em Fabricação','Crítico','C',12.0,564.39,6772.68,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('PRE-006',32,3,5,24,'Carro Para Ferramentas com Bandeja',NULL,'Novo','Em Fabricação','Crítico','C',8.0,564.39,4515.12,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('INS-001',2,3,5,24,'Carro Para Ferramentas com Bandeja',NULL,'Novo','Em Fabricação','Crítico','C',4.0,564.39,2257.56,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('TAP-016',33,3,5,24,'Bancada 2000mm com prateleira','Código 91519','Novo','Em Fabricação','Crítico','C',13.0,1116.66,14516.57,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MAN-009',12,3,5,24,'Bancada de Trabalho 2000x600','Código 91523','Novo','Em Fabricação','Crítico','C',3.0,1939.12,5817.37,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('COS-012',22,3,5,24,'Estrutura Porta Bins N3','Código 93005','Novo','Em Fabricação','Crítico','C',1.0,302.83,302.83,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('ASS-007',1,3,5,24,'Estrutura Porta Bins n3, n5, n7','Código 93017','Novo','Em Fabricação','Crítico','C',2.0,333.26,666.53,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('ACE-012',5,3,5,24,'Estrutura Porta Bins n3, n5, n7',NULL,'Novo','Em Fabricação','Crítico','C',1.0,333.26,333.26,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('PRO-016',4,3,5,24,'Estrutura Porta Bins n3, n5, n7',NULL,'Novo','Em Fabricação','Crítico','C',6.0,333.27,1999.62,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('LIN-010',3,3,5,24,'Estrutura Porta Bins n3, n5, n7',NULL,'Novo','Em Fabricação','Crítico','C',1.0,333.26,333.26,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('MON-022',30,3,5,24,'Estrutura Porta Bins n3, n5, n7',NULL,'Novo','Em Fabricação','Crítico','C',13.0,333.26,4332.44,45,NULL,'2026-12-15');
INSERT INTO "fato_ativos_capex" VALUES('SES-001',14,1,5,4,'Armário PA Master Pastas Suspensas',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','C',4.0,1483.89,5935.56,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EXP-013',20,5,5,NULL,'Lixeira Pequena','Módulo E3 - 0,60x0,60m','Novo','Em Fabricação','Crítico','C',5.0,774.3,3871.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EXP-014',20,1,5,4,'Armário Pa Master Livros e Periodicos',NULL,'Novo','Em Fabricação','Crítico','C',1.0,1791.64,1791.64,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('ACE-013',17,1,5,4,'Armário Pa Master Livros e Periodicos',NULL,'Novo','Em Fabricação','Crítico','C',1.0,1791.64,1791.64,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-002',14,1,5,4,'Armário Pa Master Livros e Periodicos',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','C',8.0,1791.64,14333.12,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-003',14,1,5,4,'Armário Pa Master Capacete Triplo 06p Colorido',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','C',8.0,2499.06,19992.51,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-004',14,1,5,4,'Armário Pa Master Capacete Quadruplo 08P',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','A',44.0,3171.71,139555.42,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COS-013',22,1,5,4,'Amário Pa Master Portas Transparentes Maior',NULL,'Novo','Em Fabricação','Crítico','C',2.0,2794.5,5589.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('PRO-017',4,1,5,4,'Amário Pa Master Portas Transparentes Maior',NULL,'Novo','Em Fabricação','Crítico','C',1.0,2794.5,2794.5,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('COS-014',22,1,5,4,'Amário Pa Master Portas Transparentes Maior',NULL,'Novo','Em Fabricação','Crítico','C',8.0,2794.5,22356.0,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-005',14,1,5,4,'Armário Pa Multi Primeiros Socorros',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','C',2.0,299.12,598.25,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-006',14,1,5,4,'Claviculario Pa Multi 96 Chaves',NULL,'Novo','Em Fabricação','Fora do Escopo Inicial','C',4.0,380.58,1522.33,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('SES-007',14,1,5,29,'Caixa Plástica 130L abertura frontal','Botinas de Segurança','Novo','Em Cotação','Fora do Escopo Inicial','C',12.0,100.36,1204.32,NULL,NULL,NULL);
INSERT INTO "fato_ativos_capex" VALUES('EST-001',10,3,5,20,'Mesa Pia 160cm com paneleiro e 1 cuba 50x40cm','Para a Copa do estúdio','Novo','Em Cotação','Fora do Escopo Inicial','C',1.0,1403.0,1403.0,NULL,NULL,NULL);
CREATE INDEX idx_fato_status ON fato_ativos_capex(status);
CREATE INDEX idx_fato_criticidade ON fato_ativos_capex(criticidade);
CREATE INDEX idx_fato_curva ON fato_ativos_capex(curva_abc);
CREATE INDEX idx_fato_fornecedor ON fato_ativos_capex(id_fornecedor);
CREATE VIEW vw_resumo_capex_macro AS
SELECT
    m.nome_macro AS categoria_macro,
    COUNT(f.id_ativo) AS qtd_itens,
    SUM(CASE WHEN f.criticidade = 'Crítico' THEN 1 ELSE 0 END) AS qtd_criticos,
    ROUND(SUM(f.valor_total), 2) AS capex_total,
    ROUND(100.0 * SUM(f.valor_total) / (SELECT SUM(valor_total) FROM fato_ativos_capex), 2) AS pct_budget
FROM fato_ativos_capex f
JOIN dim_subcategorias s ON s.id_subcategoria = f.id_subcategoria
JOIN dim_categorias_macro m ON m.id_macro = s.id_macro
GROUP BY m.nome_macro
ORDER BY capex_total DESC;
CREATE VIEW vw_status_execucao AS
SELECT
    status,
    COUNT(id_ativo) AS qtd_itens,
    ROUND(100.0 * COUNT(id_ativo) / (SELECT COUNT(*) FROM fato_ativos_capex), 2) AS pct_fisico,
    ROUND(SUM(valor_total), 2) AS valor_total,
    ROUND(100.0 * SUM(valor_total) / (SELECT SUM(valor_total) FROM fato_ativos_capex), 2) AS pct_financeiro
FROM fato_ativos_capex
GROUP BY status
ORDER BY valor_total DESC;
CREATE VIEW vw_itens_criticos_pendentes AS
SELECT
    f.id_ativo,
    m.nome_macro AS categoria_macro,
    s.nome_subcategoria AS subcategoria,
    f.nome_item,
    COALESCE(forn.nome_fornecedor, 'A Definir') AS fornecedor,
    f.status,
    f.valor_total,
    f.lead_time_dias,
    f.data_limite_entrega
FROM fato_ativos_capex f
JOIN dim_subcategorias s ON s.id_subcategoria = f.id_subcategoria
JOIN dim_categorias_macro m ON m.id_macro = s.id_macro
LEFT JOIN dim_fornecedores forn ON forn.id_fornecedor = f.id_fornecedor
WHERE f.criticidade = 'Crítico'
  AND f.status NOT IN ('Entregue', 'Não Levar', 'Inventario')
ORDER BY f.valor_total DESC;
CREATE VIEW vw_ranking_fornecedores AS
SELECT
    forn.nome_fornecedor,
    COUNT(f.id_ativo) AS qtd_itens,
    ROUND(SUM(f.valor_total), 2) AS total_negociado,
    ROUND(AVG(f.lead_time_dias), 1) AS lead_time_medio_dias
FROM fato_ativos_capex f
JOIN dim_fornecedores forn ON forn.id_fornecedor = f.id_fornecedor
GROUP BY forn.nome_fornecedor
ORDER BY total_negociado DESC;
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('dim_categorias_macro',7);
INSERT INTO "sqlite_sequence" VALUES('dim_subcategorias',33);
INSERT INTO "sqlite_sequence" VALUES('dim_grupos',5);
INSERT INTO "sqlite_sequence" VALUES('dim_unidades',7);
INSERT INTO "sqlite_sequence" VALUES('dim_fornecedores',36);
COMMIT;
