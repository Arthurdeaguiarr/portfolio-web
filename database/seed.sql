-- Projetos iniciais do portfólio
-- Uso: mysql -u root -p portfolio < database/seed.sql

USE portfolio;

DELETE FROM projects WHERE slug IN ('spaceform', 'aws-campus-leader', 'portfolio');

INSERT INTO projects (slug, title, status, display_url, demo_url, repo_url, stack, images, content, sort_order) VALUES
(
  'spaceform',
  'Spaceform',
  'in_progress',
  'spaceform.com.br',
  NULL,
  NULL,
  JSON_ARRAY('HTML', 'CSS', 'JavaScript', 'React', 'Express', 'MySQL', 'Stripe'),
  JSON_ARRAY(
    JSON_OBJECT('src', '/images/projects/spaceform-1.jpg', 'alt', JSON_OBJECT('pt', 'Landing page da Spaceform', 'en', 'Spaceform landing page')),
    JSON_OBJECT('src', '/images/projects/spaceform-2.jpg', 'alt', JSON_OBJECT('pt', 'Vitrine de produtos da Spaceform', 'en', 'Spaceform product catalog')),
    JSON_OBJECT('src', '/images/projects/spaceform-3.jpg', 'alt', JSON_OBJECT('pt', 'Dashboard do painel administrativo', 'en', 'Admin panel dashboard'))
  ),
  JSON_OBJECT(
    'pt', JSON_OBJECT(
      'summary',  'E-commerce completo para a Spaceform, uma marcenaria real: landing page, vitrine, pagamentos com Stripe e painel administrativo.',
      'problem',  'A Spaceform precisava vender seus móveis online e centralizar pedidos, clientes e mensagens em um só lugar.',
      'role',     'Desenvolvi a aplicação de ponta a ponta: interface, API, banco de dados e integração de pagamentos.',
      'solution', 'Landing page e vitrine em React, API em Express com MySQL e checkout via Stripe. O painel administrativo tem dashboard, cadastro, edição e remoção de produtos, acompanhamento de vendas e da situação dos pagamentos, informações dos clientes e caixa de mensagens enviadas pelos clientes.',
      'result',   'Projeto em desenvolvimento. Meu primeiro sistema completo para um cliente real, do banco de dados ao pagamento.'
    ),
    'en', JSON_OBJECT(
      'summary',  'Full e-commerce platform for Spaceform, a real woodworking shop: landing page, product catalog, Stripe payments and an admin panel.',
      'problem',  'Spaceform needed to sell its furniture online and keep orders, customers and messages in one place.',
      'role',     'I built the application end to end: interface, API, database and payment integration.',
      'solution', 'Landing page and catalog in React, an Express API with MySQL and Stripe checkout. The admin panel includes a dashboard, product create, edit and delete, sales and payment status tracking, customer details and an inbox for customer messages.',
      'result',   'In development. My first complete system for a real client, from database to payment.'
    )
  ),
  1
),
(
  'aws-campus-leader',
  'AWS Student Builder Campus Leader',
  'community',
  'AWS Builder Center',
  NULL,
  NULL,
  JSON_ARRAY(
    JSON_OBJECT('pt', 'Liderança', 'en', 'Leadership'),
    JSON_OBJECT('pt', 'Comunicação', 'en', 'Communication'),
    JSON_OBJECT('pt', 'Eventos', 'en', 'Events'),
    'AWS'
  ),
  JSON_ARRAY(
    JSON_OBJECT('src', '/images/projects/aws-1.jpg', 'alt', JSON_OBJECT('pt', 'Arthur palestrando para estudantes no auditório do campus', 'en', 'Arthur giving a talk to students in the campus auditorium')),
    JSON_OBJECT('src', '/images/projects/aws-2.mp4', 'type', 'video', 'alt', JSON_OBJECT('pt', 'Vídeo do programa AWS no campus', 'en', 'Video from the AWS program on campus')),
    JSON_OBJECT('src', '/images/projects/aws-3.jpg', 'alt', JSON_OBJECT('pt', 'Arthur apresentando a AWS Builder Center em sala de aula', 'en', 'Arthur presenting the AWS Builder Center in class'))
  ),
  JSON_OBJECT(
    'pt', JSON_OBJECT(
      'title',    'Líder Estudantil Campus Builder AWS',
      'summary',  'Atuei por 6 semanas como Líder Estudantil Campus Builder AWS no meu campus, aproximando os estudantes da comunidade AWS Builder Center.',
      'problem',  'Conectar estudantes de tecnologia, da primeira graduação à pós-graduação, com a comunidade e os recursos da AWS.',
      'role',     'Líder Estudantil Campus Builder AWS: planejei e executei a comunicação, as ativações e as palestras do programa.',
      'solution', '22 entregáveis em 6 semanas: 12 posts, 4 ativações, 2 palestras e 4 anúncios em sala de aula.',
      'result',   'Mais de 700 alunos de tecnologia mobilizados no campus.'
    ),
    'en', JSON_OBJECT(
      'summary',  'For 6 weeks I served as an AWS Student Builder Campus Leader on my campus, bringing students closer to the AWS Builder Center community.',
      'problem',  'Connect tech students, from first-year undergrads to graduate students, with the AWS community and its resources.',
      'role',     'AWS Student Builder Campus Leader: I planned and ran the program communication, activations and talks.',
      'solution', '22 deliverables in 6 weeks: 12 posts, 4 activations, 2 talks and 4 classroom announcements.',
      'result',   'More than 700 tech students engaged on campus.'
    )
  ),
  3
),
(
  'portfolio',
  'Portfólio',
  'done',
  'github.com/Arthurdeaguiarr',
  NULL,
  'https://github.com/Arthurdeaguiarr',
  JSON_ARRAY('React', 'Vite', 'CSS', 'Express', 'MySQL'),
  JSON_ARRAY(
    JSON_OBJECT('src', '/images/projects/portfolio-1.jpg', 'alt', JSON_OBJECT('pt', 'Hero do portfólio com título, foto e degradê laranja', 'en', 'Portfolio hero with title, photo and orange gradient')),
    JSON_OBJECT('src', '/images/projects/portfolio-2.jpg', 'alt', JSON_OBJECT('pt', 'Seção de tecnologias com cards de logos inclinados', 'en', 'Technologies section with tilted logo cards')),
    JSON_OBJECT('src', '/images/projects/portfolio-3.jpg', 'alt', JSON_OBJECT('pt', 'Seção de contato com formulário e links de e-mail, LinkedIn e GitHub', 'en', 'Contact section with a form and links to email, LinkedIn and GitHub'))
  ),
  JSON_OBJECT(
    'pt', JSON_OBJECT(
      'title',    'Este portfólio',
      'summary',  'Portfólio bilíngue com front-end em React, API em Express e banco MySQL.',
      'problem',  'Apresentar meus projetos e receber contatos com uma aplicação feita por mim, sem depender de ferramentas prontas.',
      'role',     'Design e desenvolvimento completos.',
      'solution', 'React com Vite e CSS próprio no front, em português e inglês. Na versão com servidor, uma API REST em Express salva projetos e mensagens em MySQL.',
      'result',   'Site no ar pelo GitHub Pages, em versão estática, com publicação automática a cada atualização enviada ao GitHub.'
    ),
    'en', JSON_OBJECT(
      'title',    'This portfolio',
      'summary',  'Bilingual portfolio with a React front end, an Express API and a MySQL database.',
      'problem',  'Show my projects and receive messages through an application I built myself, without ready-made site builders.',
      'role',     'Full design and development.',
      'solution', 'React with Vite and hand-written CSS on the front end, in Portuguese and English. In the server version, an Express REST API stores projects and messages in MySQL.',
      'result',   'Live on GitHub Pages as a static site, published automatically with every update pushed to GitHub.'
    )
  ),
  2
);
