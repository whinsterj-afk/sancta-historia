-- Preenche biografias e metadados de 30 santos (DATA-01).
--
-- Conteúdo redigido com fontes (Vaticano, Catholic Encyclopedia, Britannica),
-- na voz editorial católica do projeto, e CONFERIDO antes da inserção:
--   - festa de São Carlo Acutis corrigida para 12 de outubro (fonte confirmada);
--   - famous_quote mantida apenas quando é frase documentada DITA pelo próprio
--     santo (8 de 30); as demais, de autoria incerta ou ditas SOBRE o santo,
--     foram omitidas, conforme a regra do projeto de não publicar o incerto.
--
-- Atualiza só os santos por id; não cria registros nem toca em quem já tinha
-- biografia. O campo sources guarda a procedência de cada verbete.

begin;

update public.saints set
  biography = $$Nascido Simão em Betsaida, na Galileia, São Pedro foi chamado por Nosso Senhor Jesus Cristo para ser pescador de homens e recebeu o nome de Cefas, a rocha sobre a qual Cristo edificou a sua Igreja. Testemunha ocular da Transfiguração, da Paixão e da Ressurreição, professou a divindade de Jesus em Cesareia de Filipe e, após arrepender-se amargamente de sua tríplice negação, foi confirmado no ministério pastoral.

Após o Pentecostes, liderou a comunidade de Jerusalém, pregou entre judeus e gentios e exerceu o primado romano, onde selou seu testemunho com o martírio sob Nero, por volta de 64 d.C., sendo sepultado no Vaticano. É venerado como o primeiro Papa e fundamento visível da unidade apostólica.$$,
  short_description = $$Príncipe dos Apóstolos e primeiro Papa, rocha sobre a qual Cristo edificou a Igreja.$$,
  feast_day = '29 de junho',
  category = 'Apóstolo, Mártir, Papa',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/11744a.htm); Vatican.va — Necropoli Vaticana / São Pedro$$
where id = 232;  -- São Pedro Apóstolo

update public.saints set
  biography = $$Nascido na Britânia romana no século IV (c. 385), São Patrício foi capturado ainda jovem por piratas irlandeses e levado como escravo para a Irlanda, onde a oração amadureceu sua fé. Após fugir e regressar à família, formou-se para o sacerdócio e o episcopado, sendo enviado pelo Papa Celestino I para anunciar o Evangelho aos irlandeses.

Com incansável zelo missionário, organizou dioceses, fundou igrejas e mosteiros e enfrentou resistências pagãs sem recorrer à violência, consolidando o cristianismo na ilha até sua morte em Saul, por volta de 461. É venerado como apóstolo e padroeiro da Irlanda.$$,
  short_description = $$Bispo missionário que evangelizou a Irlanda e consolidou a fé cristã na ilha.$$,
  feast_day = '17 de março',
  category = 'Bispo, Missionário',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/11554a.htm); Britannica — Saint Patrick$$
where id = 21;  -- São Patrício

update public.saints set
  biography = $$Nascido Winfrid em Wessex, na Inglaterra, por volta de 675, São Bonifácio ingressou jovem na vida monástica beneditina e dedicou-se ao estudo das Escrituras e à pregação. Com mandato dos Papas Gregório II e Gregório III, tornou-se o grande apóstolo dos povos germânicos, unindo estreitamente as igrejas da Germânia à Sé de Pedro.

Reformou dioceses francas, fundou abadias como Fulda e formou um clero fiel à disciplina católica. Em 754, foi martirizado por pagãos em Dokkum, na Frísia, enquanto celebrava ou aguardava fiéis para a crisma; é venerado como mártir e padroeiro da Alemanha.$$,
  short_description = $$Monge beneditino e bispo mártir, apóstolo dos germânicos e reformador eclesial.$$,
  feast_day = '5 de junho',
  religious_order = 'Ordem de São Bento',
  category = 'Bispo, Mártir, Missionário, Religioso',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/02655a.htm); Vatican.va — Catequeses sobre São Bonifácio$$
where id = 25;  -- São Bonifácio

update public.saints set
  biography = $$Nascido em Fontaines-lès-Dijon em 1090, São Bernardo ingressou na abadia cisterciense de Cister e, em 1115, tornou-se o primeiro abade de Claraval, imprimindo vigor espiritual e expansão notável à Ordem Cisterciense. Mestre da teologia monástica e afetiva, centrou sua pregação no amor de Cristo e na mediação materna de Maria.

Conselheiro de papas e reis, combateu heresias, promoveu a paz eclesial e redigiu sermões célebres sobre o Cântico dos Cânticos até sua morte em 1153. É venerado como Doutor Melífluo e um dos maiores guias da espiritualidade medieval.$$,
  short_description = $$Abade cisterciense e Doutor da Igreja, mestre da mística e da devoção mariana.$$,
  feast_day = '20 de agosto',
  religious_order = 'Ordem Cisterciense',
  category = 'Doutor da Igreja, Religioso, Místico',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/02515b.htm); Vatican.va — Encíclica Doctor Mellifluus$$
where id = 27;  -- São Bernardo de Claraval

update public.saints set
  biography = $$Nascido em Caleruega, na Castela, por volta de 1170, São Domingos uniu profunda contemplação, pobreza evangélica e sólida formação doutrinal para responder às heresias cátaras no sul da França. Fundou a Ordem dos Pregadores (Dominicanos), confirmada pela Santa Sé em 1216, voltada ao estudo da verdade revelada e à pregação apostólica.

Sua vida de oração noturna, penitência e caridade moldou gerações de teólogos e missionários até sua morte em Bolonha, em 1221. É venerado como fundador dos dominicanos e promotor da pregação da sã doutrina.$$,
  short_description = $$Fundador da Ordem dos Pregadores, consagrou a vida ao estudo e à pregação da verdade.$$,
  feast_day = '8 de agosto',
  religious_order = 'Ordem dos Pregadores',
  category = 'Fundador, Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/05107a.htm); Vatican.va — Mensagens sobre São Domingos$$
where id = 28;  -- São Domingos de Gusmão

update public.saints set
  biography = $$Nascido em Assis em 1181 ou 1182, São Francisco deixou uma juventude abastada após ouvir o chamado de Cristo para reparar a Igreja e viver o Evangelho ao pé da letra. Fundou a Ordem dos Frades Menores, abraçando a pobreza absoluta, a fraternidade universal e a obediência filial ao Romano Pontífice.

Em 1224, no monte Alverne, recebeu os estigmas da Paixão de Nosso Senhor, tornando-se o primeiro santo registrado a partilhar visivelmente das chagas de Cristo. Morreu em Assis em 1226 e é venerado como ícone da conformidade radical a Jesus pobre e crucificado.$$,
  short_description = $$Fundador dos franciscanos, viveu a pobreza evangélica e recebeu os estigmas de Cristo.$$,
  feast_day = '4 de outubro',
  religious_order = 'Ordem dos Frades Menores',
  category = 'Fundador, Místico, Religioso',
  famous_quote = $$Laudato si', mi' Signore (Louvado sejas, meu Senhor)$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/06221a.htm); Vatican.va — Encíclica Laudato si'$$
where id = 6;  -- São Francisco de Assis

update public.saints set
  biography = $$Nascida em Assis em 1194, Santa Clara abandonou a nobreza na noite do Domingo de Ramos de 1212 para seguir o ideal evangélico de São Francisco de Assis. Estabeleceu-se em São Damião e fundou a Ordem das Irmãs Pobres (Clarissas), sendo a primeira mulher a redigir uma regra de vida religiosa aprovada por um Papa.

Defendeu com firmeza o privilégio da pobreza, sustentou a Igreja com oração e eucaristia e suportou décadas de enfermidade com alegria sobrenatural até morrer em 1253. É venerada como modelo de clausura contemplativa e fidelidade a Cristo.$$,
  short_description = $$Fundadora das Clarissas, guardiã da pobreza evangélica e da vida contemplativa.$$,
  feast_day = '11 de agosto',
  religious_order = 'Ordem de Santa Clara',
  category = 'Fundadora, Virgem, Mística',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/03786a.htm); Vatican.va — Documentos sobre Santa Clara$$
where id = 29;  -- Santa Clara de Assis

update public.saints set
  biography = $$Nascido Fernando de Bulhões em Lisboa, por volta de 1195, ingressou inicialmente nos Cônegos Regrantes de Santo Agostinho e, movido pelo testemunho dos mártires franciscanos, passou à Ordem dos Frades Menores. Dotado de extraordinário domínio das Escrituras e eloquência, pregou contra as heresias na Itália e na França.

Seus sermões atraíam multidões e sua solicitude pelos pobres e oprimidos marcou profundamente a piedade popular até sua morte em Pádua, em 1231. É venerado como Doutor Evangélico e intercessor nas causas perdidas e na recuperação de objetos.$$,
  short_description = $$Frade franciscano e Doutor da Igreja, célebre pregador e defensor dos pobres.$$,
  feast_day = '13 de junho',
  religious_order = 'Ordem dos Frades Menores',
  category = 'Doutor da Igreja, Presbítero, Religioso',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/01556a.htm); Britannica — Saint Anthony of Padua$$
where id = 30;  -- Santo Antônio de Pádua

update public.saints set
  biography = $$Nascido João de Fidanza em Bagnoregio, por volta de 1221, São Boaventura entrou na Ordem dos Frades Menores e tornou-se mestre em Paris e ministro-geral da ordem. Conhecido como o Doutor Seráfico, harmonizou a filosofia cristã com a mística franciscana, mostrando que todo conhecimento culmina na união com Deus.

Cardeal-bispo de Albano, desempenhou papel decisivo na preparação do Concílio de Lião II, onde faleceu em 1274. É venerado como segundo fundador espiritual dos franciscanos e grande Doutor da Igreja.$$,
  short_description = $$Doutor Seráfico e cardeal franciscano, uniu teologia escolástica e mística cristã.$$,
  feast_day = '15 de julho',
  religious_order = 'Ordem dos Frades Menores',
  category = 'Doutor da Igreja, Bispo, Religioso, Místico',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/02648b.htm); Britannica — Saint Bonaventure$$
where id = 31;  -- São Boaventura

update public.saints set
  biography = $$Nascido em Roccasecca por volta de 1225, São Tomás de Aquino ingressou na Ordem dos Pregadores e tornou-se o maior sintetizador da teologia católica, conhecido como o Doutor Angélico. Na Suma Teológica e em seus comentários bíblicos, demonstrou que a razão reta e a fé revelada procedem do mesmo Deus e não se contradizem.

Compôs também hinos eucarísticos de rara profundidade teológica, como o Pange lingua e o Tantum ergo, e faleceu na abadia de Fossanova em 1274. É venerado como guia seguro da doutrina católica e padroeiro das escolas e universidades.$$,
  short_description = $$Doutor Angélico dominicano, sistematizou a teologia católica e a liturgia eucarística.$$,
  feast_day = '28 de janeiro',
  religious_order = 'Ordem dos Pregadores',
  category = 'Doutor da Igreja, Presbítero, Religioso',
  famous_quote = $$A graça não destrói a natureza, mas a aperfeiçoa (Gratia non tollit naturam, sed perficit)$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/14663b.htm); Vatican.va — Encíclica Aeterni Patris$$
where id = 7;  -- São Tomás de Aquino

update public.saints set
  biography = $$Nascida em Sena em 1347, Santa Catarina integrou a Ordem Terceira de São Domingos e viveu uma intensa união esponsal com Cristo crucificado, expressa em seu Diálogo da Divina Providência e em centenas de cartas. Sem temer o poder temporal, exortou príncipes e autoridades à paz e à fidelidade à Igreja.

Sua intercessão e firmeza moral ajudaram a impulsionar o retorno do Papa Gregório XI de Avinhão a Roma em 1377, e ela faleceu na Cidade Eterna em 1380. É venerada como Doutora da Igreja e padroeira da Itália e da Europa.$$,
  short_description = $$Mística dominicana e Doutora da Igreja, impulsionou o retorno do Papado a Roma.$$,
  feast_day = '29 de abril',
  religious_order = 'Ordem dos Pregadores (Terceira Ordem)',
  category = 'Doutor da Igreja, Virgem, Mística',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/03447a.htm); Vatican.va — Documentos sobre Santa Catarina de Sena$$
where id = 32;  -- Santa Catarina de Sena

update public.saints set
  biography = $$Nascido em Valência em 1350, São Vicente Ferrer ingressou na Ordem dos Pregadores e destacou-se como teólogo, diplomata e pregador itinerante de extraordinário impacto. Percorreu a Espanha, a França, a Itália e outras regiões chamando à conversão, à penitência e à recepção dos sacramentos.

Atuou com zelo pela unidade da Igreja durante o Grande Cisma do Ocidente e faleceu em Vannes, na Bretanha, em 1419. É venerado como um dos maiores pregadores populares da história católica.$$,
  short_description = $$Pregador dominicano itinerante que exortou multidões à conversão e à unidade da Igreja.$$,
  feast_day = '5 de abril',
  religious_order = 'Ordem dos Pregadores',
  category = 'Presbítero, Missionário, Religioso',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/15398b.htm); Britannica — Saint Vincent Ferrer$$
where id = 33;  -- São Vicente Ferrer

update public.saints set
  biography = $$Nascido em Loyola em 1491, Íñigo de Loyola foi cavaleiro até que uma grave ferida em batalha o conduziu a um discernimento profundo dos movimentos da alma. Redigiu os Exercícios Espirituais, método clássico para buscar e cumprir a vontade de Deus em todas as coisas.

Em Paris, reuniu os primeiros companheiros que deram origem à Companhia de Jesus, aprovada pelo Papa Paulo III em 1540, dedicando-se à educação, às missões e ao serviço irrestrito ao Vigário de Cristo até morrer em Roma, em 1556. É venerado como mestre do discernimento espiritual.$$,
  short_description = $$Fundador dos jesuítas, autor dos Exercícios Espirituais e mestre do discernimento.$$,
  feast_day = '31 de julho',
  religious_order = 'Companhia de Jesus',
  category = 'Fundador, Presbítero, Místico',
  famous_quote = $$Ad maiorem Dei gloriam (Para maior glória de Deus)$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/07639c.htm); Vatican.va — Mensagens sobre Santo Inácio de Loyola$$
where id = 34;  -- Santo Inácio de Loyola

update public.saints set
  biography = $$Nascido em Navarra em 1506, São Francisco Xavier foi cofundador da Companhia de Jesus e um dos maiores missionários da história da Igreja. Enviado por Dom João III e pelo Papa Paulo III ao Oriente, evangelizou Goa, o sul da Índia, o Sudeste Asiático e o Japão.

Batizou multidões, cuidou de enfermos e adaptou sua abordagem pastoral às culturas locais sem diluir o Evangelho, morrendo em 1552 na ilha de Sanchão, às portas da China. É venerado como padroeiro das missões católicas.$$,
  short_description = $$Cofundador jesuíta e incansável apóstolo do Oriente, padroeiro das missões.$$,
  feast_day = '3 de dezembro',
  religious_order = 'Companhia de Jesus',
  category = 'Missionário, Presbítero, Religioso',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/06236a.htm); Britannica — Saint Francis Xavier$$
where id = 35;  -- São Francisco Xavier

update public.saints set
  biography = $$Nascida em Ávila em 1515, Santa Teresa de Jesus viveu uma conversão profunda na vida carmelitana e empreendeu a reforma do Carmelo, restaurando a austeridade, o silêncio e a oração mental. Fundou conventos de Carmelitas Descalças em toda a Espanha apesar de severas oposições.

Em obras como Castelo Interior e Caminho de Perfeição, descreveu com clareza magistral os graus da oração e da união com Deus até falecer em Alba de Tormes, em 1582. É venerada como Doutora da Igreja e mestra da vida contemplativa.$$,
  short_description = $$Reformadora do Carmelo e Doutora da Igreja, mestra da oração e da vida mística.$$,
  feast_day = '15 de outubro',
  religious_order = 'Ordem dos Carmelitas Descalços',
  category = 'Doutora da Igreja, Fundadora, Virgem, Mística',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/14515b.htm); Vatican.va — Documentos sobre Santa Teresa de Jesus$$
where id = 8;  -- Santa Teresa de Ávila

update public.saints set
  biography = $$Nascido em Florença em 1515, São Filipe Néri viveu em Roma como leigo de ardente caridade antes de ser ordenado sacerdote e fundar a Congregação do Oratório. Uniu oração contínua, confissão paciente e santa alegria para reconduzir jovens e adultos a Cristo.

Sua simplicidade evangélica, o dom da leitura dos corações e o ardor do Espírito Santo — que teria dilacerado suas costelas durante a oração — marcaram profundamente a Roma pós-tridentina até sua morte em 1595. É venerado como o Apóstolo de Roma.$$,
  short_description = $$Fundador do Oratório e Apóstolo de Roma, uniu direção espiritual e alegria cristã.$$,
  feast_day = '26 de maio',
  religious_order = 'Congregação do Oratório',
  category = 'Fundador, Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/12018a.htm); Britannica — Saint Philip Neri$$
where id = 36;  -- São Filipe Néri

update public.saints set
  biography = $$Nascido em Fontiveros em 1542, São João da Cruz auxiliou Santa Teresa de Ávila na reforma carmelitana masculina e suportou cárcere e maus-tratos de confrades contrários à renovação. Durante o cativeiro em Toledo, compôs poesias de sublime beleza teológica.

Em Subida do Monte Carmelo, Noite Escura e Cântico Espiritual, ensinou que a purificação passiva e ativa conduz a alma à união transformante com Deus, morrendo em Úbeda em 1591. É venerado como Doutor Místico da Igreja.$$,
  short_description = $$Carmelita descalço e Doutor Místico, expôs o caminho da purificação até Deus.$$,
  feast_day = '14 de dezembro',
  religious_order = 'Ordem dos Carmelitas Descalços',
  category = 'Doutor da Igreja, Presbítero, Místico, Religioso',
  famous_quote = $$Ao entardecer te examinarão no amor (En la tarde te examinarán en el amor)$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/08480a.htm); Vatican.va — Mensagens sobre São João da Cruz$$
where id = 37;  -- São João da Cruz

update public.saints set
  biography = $$Nascido em Pouy, na França, em 1581, São Vicente de Paulo consagrou seu sacerdócio ao serviço dos pobres, dos doentes, dos presos e da formação do clero. Fundou a Congregação da Missão (Lazaristas) e, com Santa Luísa de Marillac, as Filhas da Caridade.

Transformou a assistência social católica em obra organizada e profundamente evangélica, enxergando em cada miserável o próprio Cristo sofredor até morrer em Paris, em 1660. É venerado como apóstolo da caridade.$$,
  short_description = $$Fundador dos lazaristas e das Filhas da Caridade, dedicou-se ao serviço dos pobres.$$,
  feast_day = '27 de setembro',
  religious_order = 'Congregação da Missão',
  category = 'Fundador, Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/15395a.htm); Britannica — Saint Vincent de Paul$$
where id = 38;  -- São Vicente de Paulo

update public.saints set
  biography = $$Nascido em Montfort-sur-Meu em 1673, São Luís Maria foi sacerdote missionário incansável que pregou missões populares na França, renovando a fé e a devoção eucarística e mariana. Fundou a Companhia de Maria (Montfortinos) e as Filhas da Sabedoria.

Em Tratado da Verdadeira Devoção à Santíssima Virgem, apresentou a consagração total a Jesus por meio de Maria como caminho seguro de fidelidade batismal até morrer em Saint-Laurent-sur-Sèvre, em 1716. É venerado como mestre da espiritualidade mariana.$$,
  short_description = $$Missionário e fundador montfortino, sistematizou a consagração a Jesus por Maria.$$,
  feast_day = '28 de abril',
  religious_order = 'Missionários da Companhia de Maria',
  category = 'Fundador, Presbítero, Missionário',
  famous_quote = $$Ad Jesum per Mariam (A Jesus por Maria)$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/10542a.htm); Vatican.va — Mensagens sobre São Luís Maria Grignion de Montfort$$
where id = 39;  -- São Luís Maria Grignion de Montfort

update public.saints set
  biography = $$Nascido em Nápoles em 1696, Santo Afonso abandonou uma carreira jurídica brilhante para tornar-se sacerdote e fundar a Congregação do Santíssimo Redentor (Redentoristas), voltada à evangelização dos mais abandonados. Foi bispo de Sant'Agata de' Goti e escritor fecundo.

Equilibrou a teologia moral católica entre o rigorismo excessivo e o laxismo, além de difundir a visita ao Santíssimo Sacramento e a devoção mariana até falecer em Nocera dei Pagani, em 1787. É venerado como Doutor da Igreja e padroeiro dos confessores e moralistas.$$,
  short_description = $$Fundador redentorista, bispo e Doutor da Igreja, mestre da teologia moral.$$,
  feast_day = '1 de agosto',
  religious_order = 'Congregação do Santíssimo Redentor',
  category = 'Doutor da Igreja, Bispo, Fundador, Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/01228a.htm); Britannica — Saint Alphonsus Liguori$$
where id = 40;  -- Santo Afonso de Ligório

update public.saints set
  biography = $$Nascido em Dardilly, na França, em 1786, São João Maria Vianney enfrentou enormes dificuldades nos estudos antes de ser ordenado sacerdote e enviado à pequena paróquia de Ars. Ali, por meio de jejuns severos, oração prolongada e zelo sacramental, transformou profundamente a vida espiritual da região.

Passava até mais de doze horas diárias no confessionário, reconciliando almas com Deus e mostrando a grandeza do sacerdócio católico até morrer em 1859. É venerado como o Santo Cura de Ars e padroeiro dos párocos.$$,
  short_description = $$Pároco de Ars, exemplo de pobreza, zelo eucarístico e ministério incansável na confissão.$$,
  feast_day = '4 de agosto',
  category = 'Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/08481a.htm); Vatican.va — Carta Sacerdotii nostri primordia$$
where id = 41;  -- São João Maria Vianney

update public.saints set
  biography = $$Nascido em Castelnuovo d'Asti em 1815, Dom Bosco dedicou a vida à educação cristã e à promoção humana de jovens pobres e abandonados em Turim. Desenvolveu o sistema preventivo, fundado na razão, na religião e no amor, unindo oficinas, escolas e vida sacramental.

Fundou a Sociedade de São Francisco de Sales (Salesianos) e, com Santa Maria Domingas Mazzarello, as Filhas de Maria Auxiliadora, falecendo em Turim em 1888. É venerado como pai e mestre da juventude.$$,
  short_description = $$Fundador dos salesianos, educador da juventude pobre por meio do sistema preventivo.$$,
  feast_day = '31 de janeiro',
  religious_order = 'Sociedade de São Francisco de Sales',
  category = 'Fundador, Presbítero',
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/08386a.htm); Vatican.va — Mensagens sobre São João Bosco$$
where id = 42;  -- São João Bosco

update public.saints set
  biography = $$Nascida em Alençon, na França, em 1873, Teresa Martin entrou aos quinze anos no Carmelo de Lisieux, onde viveu uma existência aparentemente oculta, marcada pela confiança filial em Deus. Elaborou a pequena via ou caminho de infância espiritual, reconhecendo-se pequena e inteiramente dependente da misericórdia divina.

Em História de uma Alma, revelou a profundidade de sua vocação no coração da Igreja, falecendo em 1897 aos vinte e quatro anos. É venerada como Doutora da Igreja e padroeira das missões.$$,
  short_description = $$Carmelita de Lisieux e Doutora da Igreja, ensinou a pequena via de confiança em Deus.$$,
  feast_day = '1 de outubro',
  religious_order = 'Ordem dos Carmelitas Descalços',
  category = 'Doutora da Igreja, Virgem, Religiosa',
  famous_quote = $$No coração da Igreja, minha Mãe, eu serei o Amor$$,
  sources = $$Catholic Encyclopedia (newadvent.org/cathen/14515a.htm); Vatican.va — Divini Amoris Scientia$$
where id = 43;  -- Santa Teresinha do Menino Jesus

update public.saints set
  biography = $$Nascido Francesco Forgione em Pietrelcina em 1887, São Padre Pio ingressou nos Capuchinhos e viveu a maior parte de seu ministério em San Giovanni Rotondo. Em setembro de 1918, recebeu os estigmas da Paixão de Cristo, que permaneceram visíveis por cinquenta anos.

Foi um confessor extraordinariamente procurado, fundador da Casa Alívio do Sofrimento e intercessor incansável pela conversão dos pecadores até sua morte em 1968. É venerado como testemunha emblemática da cruz, da eucaristia e da misericórdia.$$,
  short_description = $$Frade capuchinho estigmatizado, confessor célebre e fundador de obra hospitalar.$$,
  feast_day = '23 de setembro',
  religious_order = 'Ordem dos Frades Menores Capuchinhos',
  category = 'Presbítero, Religioso, Místico',
  sources = $$Vatican.va — Homilia de Canonização de Padre Pio (2002); Britannica — Saint Padre Pio$$
where id = 46;  -- São Padre Pio

update public.saints set
  biography = $$Nascido em Zduńska Wola em 1894, São Maximiliano Maria Kolbe foi frade franciscano conventual que dedicou sua vida ao apostolado da imprensa e à devoção à Imaculada Conceição, fundando a Milícia da Imaculada e Niepokalanów.

Preso pelos nazistas durante a Segunda Guerra Mundial, manteve o ministério clandestino no campo de Auschwitz e, em agosto de 1941, ofereceu-se voluntariamente para morrer no lugar de um pai de família condenado à fome. É venerado como mártir da caridade.$$,
  short_description = $$Franciscano conventual e mártir de Auschwitz, ofereceu a vida por um companheiro.$$,
  feast_day = '14 de agosto',
  religious_order = 'Ordem dos Frades Menores Conventuais',
  category = 'Mártir, Presbítero, Religioso',
  sources = $$Vatican.va — Homilia de Canonização de Maximiliano Kolbe (1982); Britannica — Saint Maximilian Kolbe$$
where id = 44;  -- São Maximiliano Kolbe

update public.saints set
  biography = $$Nascido em Barbastro em 1902, São Josemaria Escrivá foi ordenado sacerdote em 1925 e, em 2 de outubro de 1928, recebeu a inspiração que deu origem ao Opus Dei, prelazia pessoal voltada a recordar o chamado universal à santidade no meio do mundo.

Ensinou que o trabalho ordinário, os deveres familiares e as circunstâncias cotidianas podem ser santificados pela união com Cristo e pelo espírito de filiação divina, falecendo em Roma em 1975. É venerado como impulsionador da espiritualidade do laicato.$$,
  short_description = $$Fundador do Opus Dei, pregou a santificação do trabalho e da vida cotidiana.$$,
  feast_day = '26 de junho',
  category = 'Fundador, Presbítero',
  sources = $$Vatican.va — Homilia de Canonização de Josemaria Escrivá (2002); Britannica — Saint Josemaria Escrivá$$
where id = 48;  -- São Josemaria Escrivá

update public.saints set
  biography = $$Nascida Helena Kowalska em Głogowiec, na Polônia, em 1905, ingressou na Congregação das Irmãs de Nossa Senhora da Misericórdia em Cracóvia. Por meio de visões e locuções interiores de Nosso Senhor Jesus Cristo, tornou-se apóstola da Divina Misericórdia.

Em seu Diário, registrou os pedidos de Cristo para a veneração da imagem da Misericórdia, a recitação do Terço, a Hora da Misericórdia e a festa litúrgica correspondente, falecendo em 1938. É venerada como mensageira da misericórdia de Deus.$$,
  short_description = $$Religiosa polonesa e apóstola da Divina Misericórdia, registrou os pedidos de Cristo.$$,
  feast_day = '5 de outubro',
  religious_order = 'Congregação das Irmãs de Nossa Senhora da Misericórdia',
  category = 'Virgem, Religiosa, Mística',
  famous_quote = $$Jesus, eu confio em Vós (Jezu, ufam Tobie)$$,
  sources = $$Vatican.va — Homilia de Canonização de Faustina Kowalska (2000); Vatican.va — Encíclica Dives in Misericordia$$
where id = 45;  -- Santa Faustina Kowalska

update public.saints set
  biography = $$Nascida Anjezë Gonxhe Bojaxhiu em Skopje em 1910, Santa Teresa de Calcutá atuou como religiosa de Loreto antes de receber, em 1946, o chamado para servir os mais pobres entre os pobres nas ruas de Calcutá. Fundou as Missionárias da Caridade, aprovadas pela Igreja.

Converteu a compaixão evangélica em acolhimento concreto de moribundos, leprosos e abandonados, sustentando-se pela oração e pela confiança na Providência mesmo em meio a longa aridez interior, até morrer em 1997. É venerada como ícone da caridade ativa.$$,
  short_description = $$Fundadora das Missionárias da Caridade, serviu os mais pobres de Calcutá com amor.$$,
  feast_day = '5 de setembro',
  religious_order = 'Missionárias da Caridade',
  category = 'Fundadora, Religiosa, Missionária',
  sources = $$Vatican.va — Homilia de Canonização de Teresa de Calcutá (2016); Britannica — Saint Teresa of Calcutta$$
where id = 47;  -- Santa Teresa de Calcutá

update public.saints set
  biography = $$Nascido Karol Józef Wojtyła em Wadowice, na Polônia, em 1920, viveu a opressão nazista e comunista antes de ser eleito Papa em 1978, inaugurando um pontificado marcante de quase vinte e sete anos. Conduziu a Igreja na aplicação do Concílio Vaticano II e promulgou o Catecismo da Igreja Católica.

Viajou pelo mundo inteiro anunciando o Evangelho, defendendo a dignidade da vida humana e confiando a Igreja a Maria (Totus tuus), até falecer no Vaticano em 2005. É venerado como pastor universal de grande estatura doutrinal e testemunhal.$$,
  short_description = $$Papa de 1978 a 2005, impulsionou o Vaticano II, o Catecismo e a nova evangelização.$$,
  feast_day = '22 de outubro',
  category = 'Papa, Bispo',
  famous_quote = $$Não tenhais medo! Abri, antes, escancarai as portas a Cristo!$$,
  sources = $$Vatican.va — Biografia oficial de João Paulo II; Vatican.va — Homilia de Canonização de João Paulo II e João XXIII (2014)$$
where id = 9;  -- São João Paulo II

update public.saints set
  biography = $$Nascido em Londres em 1991 e criado em Milão, São Carlo Acutis destacou-se desde a infância por sua piedade eucarística diária, pela recitação do Rosário e pela amizade com os pobres. Colocou seus talentos de informática a serviço da evangelização, catalogando milagres eucarísticos reconhecidos pela Igreja.

Enfrentou uma leucemia fulminante com serenidade e oferecimento a Deus e a Igreja, falecendo em Monza em 2006, aos quinze anos. É venerado como testemunha contemporânea da santidade juvenil e do amor à Eucaristia.$$,
  short_description = $$Jovem leigo apaixonado pela Eucaristia, catalogou milagres eucarísticos na internet.$$,
  feast_day = '12 de outubro',
  category = 'Leigo',
  sources = $$Vatican.va — Publicações e comunicados sobre Carlo Acutis; Diocese de Assis — Portal oficial de Carlo Acutis$$
where id = 49;  -- São Carlo Acutis

commit;