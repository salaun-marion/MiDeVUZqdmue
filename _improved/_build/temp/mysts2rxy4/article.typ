// Created with jtex v.1.0.21
#import "jdh.typ": *

#import "myst-imports.typ": *

#let tableStyle = (
  map-cells: cell => {
    if (cell.y == 0) {
      return (..cell, content: strong(text(cell.content, 8pt)))
    }
    (..cell, content: text(cell.content, 8pt))
  },
  auto-vlines: false,
  map-hlines: line => {
    if (line.y == 0 or line.y == 1) {
      line.stroke = gray + 1pt;
    } else {
      line.stroke = 0pt;
    }
    return line
  },
)

#show: template.with(
  frontmatter: (
    title: "In Search of Truth: History of Education and the Use of GenAI, A Way To Train Reflective Teachers?!",
          open-access: true,
        github: "https://github.com/salaun-marion/MiDeVUZqdmue",
            date: datetime(
      year: 2026,
      month: 12,
      day: 18,
    ),
        keywords: ("history of education","reflexivity","teacher training","cross-curricular skills",),
      authors: (
        (
        name: "Giorgia Masoni",
          orcid: "0000-0001-9129-5200",
            email: "giorgia.masoni@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Gaëlle Martin",
          orcid: "0009-0002-5779-4166",
            email: "gaelle.martin@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Emmanuelle Vollenweider",
            email: "emmanuelle.vollenweider@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Nicolas Perrin",
          orcid: "0000-0001-9087-3793",
            email: "nicolas.perrin@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Marcel Grosjean",
          orcid: "0000-0002-4635-4475",
            email: "marcel.grosjean@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Sabina Calastri",
          orcid: "0009-0001-5835-9855",
            email: "sabina-giorgia.calastri@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "David Piot",
          orcid: "0000-0001-7126-3914",
            email: "david.piot@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Maxime Villet",
            email: "maxime.villet@hepl.ch",
            affiliations: ("1"),
        ),
        (
        name: "Laura Vita",
            email: "laura.vita@hepl.ch",
            affiliations: ("1"),
        ),
      ),
    affiliations: (
        (
        id: "1",
        name: "Haute Ecole Pédagogique Vaud",
      ),
      ),
      license: (id: "CC-BY-NC-ND-4.0", name: "Creative Commons Attribution Non Commercial No Derivatives 4.0 International", url: "https://creativecommons.org/licenses/by-nc-nd/4.0/"),
    ),
  options: (
      qr_code: "files/qr-113af46662feec255417b2d304863577.png",
        fingerprint: "files/fingerprint-aa54d840b688814bba5f7b1d078fde35.svg",
        article_url: "https://journalofdigitalhistory.org/en/article/MiDeVUZqdmue",
        forthcoming: true,
        figure_placement: "none",
    ),
  parts: (
      abstract: [The emergence of Generative Artificial Intelligence (GenAI) challenges the epistemological foundations of knowledge production and raises new issues in teacher education. This article explores how the history of education can contribute to developing a critical, ethical, and reflexive professional posture among future teachers. Our approach builds on the tensions between the probabilistic logic of GenAI and the principles of historical critique, particularly source evaluation, contextualisation, cross-referencing, and bias identification. Rather than considering GenAI as a radical rupture, we argue for situating it within a longer history of educational technologies and pedagogical practices. Drawing on a Design-Based Research (DBR) approach, our research focuses on the design and iterative development of a training framework combining historical methods with the use of GenAI tools, particularly retrieval-augmented generation (RAG). This framework aims to foster constructive doubt by encouraging future teachers to question AI-generated historical narratives, examine their production processes, and reconsider the apparent self-evidence of their own professional practices. We thus position the history of education not merely as disciplinary content, but as a training lever for developing historically grounded, critically informed, and ethically responsible professional practices.],
    ),
  )

// This may be moved below the first paragraph to start columns later
// #set page(columns: 2, margin: (x: 1.5cm, y: 2cm),)

/* Written by MyST v1.10.1 */

#jdh-cell(2)
//  #region editable=true slideshow={"slide_type": ""} 

= Introduction <introduction>

//  #endregion 


#jdh-cell(3)
//  #region 

Generative artificial intelligence (GenAI) models challenge researchers in the humanities and call on them to rethink their methods, subjects and critical stance #cite(<clavert_lhistoire_2024>). Historians are invited to question the uses and implications of these technologies in the production of knowledge about the past #cite(<meadows_artificial_2023>). The widespread use of GenAI tools by pupils and students in their education also introduces this tension into the field of teacher training. These issues invite those involved in tertiary education to consider how to encourage the development of a critical stance among their students  and, in our case, future teachers regarding GenAI.

//  #endregion 


#jdh-cell(4)
//  #region 

In this context, the history of education, as a critical and reflective discipline, appears to be a lever for understanding, contextualising and questioning the use of GenAI in schools and universities. Rooted in a tradition that is at once socio-historical, pedagogical and praxeological #cite(<wagnon_sylvain_lhistoire_2018>), the history of education helps to foster a critical professional culture. It thus enables the historicisation of pedagogical reflection #cite(<novoa_nouvelle_1997>) while providing a valuable tool to help future teachers develop an ethical, reflective and contextualised approach #cite(<bandini_manifesto_2019>). Furthermore, #cite(<petit_rencontre_2022>) emphasised the importance of not approaching GenAI as a radical break in the history of educational technology, but rather as part of a long genealogy of pedagogical transformations. Thus, the history of education is not merely a subject to be taught, but also a lever for training teachers who are capable of critical reflection and of questioning pedagogical discourses.

//  #endregion 


#jdh-cell(5)
//  #region 

In response to this situation, we are designing and testing a training program that combines a historical approach (source analysis, contextualization, critical reading and interpretation) with the use of GenAI. Our study, conceived as interdisciplinary and exploratory, is a qualitative pedagogical investigation that brings digital technologies into dialogue with historical scholarship and, more specifically, examines their potential deployment within teacher education programs. This program should encourage the emergence of constructive doubt among students #cite(<petit_rencontre_2022>). The historical approach should make it possible to question the reconstructions of the past proposed by GenAI, as well as their production processes and biases #cite(<meadows_artificial_2023>). We are fully aware that this constitutes only a glimpse in time and that it is challenging to model a training design involving rapidly evolving technologies\; nevertheless, we hope that this contribution will highlight a set of key considerations and stimulate discussion relevant to their integration into teacher education programs.

//  #endregion 


#jdh-cell(6)
After discussing the potential of adopting a historical approach (and the tools of the historian) to question the outputs of GenAI, we will outline the context, theoretical framework and methodology used to carry out this research. We will then move on to presenting and discussing the results obtained.


#jdh-cell(7)
= Problem <problem>


#jdh-cell(8)
//  #region 

Our exploratory research approach is based on the tensions between the functioning of GenAI models and the principles of historical criticism. GenAI models produce texts based on massive documentary databases. However, they operate without clearly explaining their sources, without contextualization, and according to a probabilistic logic that does not meet the requirements of truth. Their functioning therefore consists of estimates based on reconfigured and thus "blurred" data #cite(<sternfeld_ai-as-historian_2023>) #cite(<petit_rencontre_2022>) #cite(<kansteiner_digital_2022>).

//  #endregion 


#jdh-cell(9)
//  #region 

In the field of history, this dynamic comes into direct conflict with the principles of historical criticism: gathering and evaluating sources, cross-checking documents, contextualizing statements, and identifying biases. GenAI generates narratives of the past without historiography, without a critical framework, without debate – all elements that constitute the epistemology of history #cite(<prost_douze_2010>).

//  #endregion 


#jdh-cell(10)
//  #region 

In teacher training, the history of education can play a dual role: on the one hand, it sheds light on the historical dynamics of the production and circulation of pedagogical knowledge\; on the other hand, it contributes to the development of a critical stance towards GenAI and its uses in training. To do this, students must be guided in integrating the tools of the historian. First, summarise and articulate the nature of the historical process said as "source-reading-writing" #cite(<clavert_lhistoire_2024>). Second, collect and evaluate sources, cross-checking documents, contextualise statements, and identify biases. Thirdly, they must analyse sources, place them in their context of production, and proceed to a critical reading and interpretation #cite(<prost_douze_2010>). This approach teaches students that truth is the result of a construction of relationships and cannot be reduced to a single proposition #cite(<munn_truth_2024>). The reconstruction of truth articulates tertiary, secondary and primary retentions that can be questioned #cite(<rouvroy_regime_2015>). The use of GenAI questions the object of truth #cite(<rovira_martorell_artificial_2025>), and even the very notion of truth, by distinguishing between a coherentist approach to truth (specific to LLM) and an approach that articulates coherentism and correspondence (specific to humans) #cite(<compagno_notion_2025>).

//  #endregion 


#jdh-cell(11)

#hermeneutics-block[
We therefore hypothesise that the teaching of the history of education is the place to question the use of GenAI in terms of how it works, the knowledge being constructed in a training process, and teaching practices. In other words, we believe that reflection on the "gestures of the historian" plays a role in teacher training, but that it also allows us to question the use of GenAI and professional practice.


]


#jdh-cell(12)
The rapid evolution of GenAI, which may weaken, or even render obsolete, analyses based on identifying their limitations, is a limitation of our approach. Such an objection, however, rests on an implicit focus on system performance as the primary horizon of analysis. The perspective adopted in our exploratory study operates at a different level. It is important to distinguish, on the one hand, the technical capacity of systems to produce increasingly plausible outputs, and, on the other, the conditions under which these outputs are produced, as well as the ways in which they are appropriated by users and, in our specific case, by students. While the former dimension is indeed subject to rapid change, the latter raises didactic, epistemological, and critical issues that are not resolved by improvements in the performance of GenAI.


#jdh-cell(13)
//  #region 

From this standpoint, the value of engaging with the history of education does not lie in identifying contingent "limitations" of current GenAI, but in highlighting interpretive frameworks that make it possible to interrogate the nature of the knowledge produced, the regimes of evidence mobilized, and the forms of authority associated with them. The continuous improvement of GenAI, by increasing the plausibility of its outputs, in fact reinforces the need for such critical work. The analyses proposed #cite(<longo_empire_2025>) support this line of reasoning by showing that algorithmic approaches encounter limitations that are not merely due to the provisional state of the technology, but stem from more fundamental constraints, particularly those related to the discrete formalization of continuous and historically situated phenomena. Consequently, outputs generated by such systems, however convincing they may appear, remain constructions whose validity cannot be assessed independently of their conditions of production.

//  #endregion 


#jdh-cell(14)
Within this perspective, the distinction between GenAI as an aid and as a prosthesis does not depend on the degree of technological sophistication, but rather on the type of relationship that students establish with these tools. This relationship involves choices of use, forms of delegation, and interpretive frameworks that, as such, constitute a central object of inquiry for the field of education. In this respect, the ongoing evolution of GenAI does not invalidate the present analysis\; on the contrary, it underscores its continued relevance.


#jdh-cell(15)
To test our hypothesis, we have focused part of a seminar in our training program on the history of education approach. To stimulate questions among students and encourage debates that could link the functioning of GenAI, historical approaches and professional practices, we designed activities dedicated to the figure of Henri Roorda and the history of certain educational approaches.


#jdh-cell(16)
= Theoretical framework <theoretical-framework>


#jdh-cell(17)
//  #region 

To design the training program and analyse the practices it induces, we refer to the philosophy of technology #cite(<alombert_penser_2025>) #cite(<stiegler_bifurquer_2020>) and the historical approach #cite(<bloch_apologie_1949>) #cite(<prost_douze_2010>). We specifically focus on the possibility of problematising, in training, the relationship between the functioning of GenAI and the historical approach to question how truth – or more modestly, our frames of reference – is constructed regarding educational practices.

//  #endregion 


#jdh-cell(18)
//  #region 

We therefore try to encourage students and future teachers to adopt an attitude that allows them to avoid delegating their thinking to GenAI #cite(<perrin_hypotheses_2025>). Technology is an integral and constitutive part of humanity. Technology is a Pharmakon #cite(<alombert_penser_2025>): it is neither good nor bad in itself. The challenge is therefore to think with GenAI, to use it as an aid rather than a prosthesis #cite(<perrin_hypotheses_2025>).

//  #endregion 


#jdh-cell(19)
//  #region 

The challenge for students is therefore to learn to identify and question the categories induced using GenAI and, consequently, the categories of thought #cite(<perrin_relational_2024>), in the historical approach, in training practices and in professional action.

//  #endregion 


#jdh-cell(20)
//  #region 

However, such an approach is paradoxical, as it would require students, who are not yet experts in the content covered in seminars, to question the quality of texts generated by AI #cite(<perrin_hypotheses_2025>). This is why the role of the collective is essential in questioning the categories induced by technology by conducting controversies, which reflect a formulation of thought held by argumentative constraints #cite(<alombert_digital_2024>).

//  #endregion 


#jdh-cell(21)
//  #region 

The aim, therefore, is to foster bifurcations, understood as singular propositions that reconfigure knowledge, institutions, and practices #cite(<stiegler_bifurquer_2020>). In other words, the objective is to encourage the confrontation of arguments considering the complexity of a given situation, thereby moving beyond a profiling logic that reduces situations to discrete parameters, and instead considering their irreducible singularity. This approach is fundamental in an educational context, where the goal is to develop learner's adaptability (rather than mere adaptation) in an environment characterized by rapid change, in which responses that prevail today may not necessarily remain relevant tomorrow.

//  #endregion 


#jdh-cell(22)
With this in mind, and to elicit controversy, we chose to focus on the figure of Henri Roorda. His trajectory, marked by tensions between political commitments, pedagogical positions, and cultural embeddedness, does not lend itself to a univocal reading\; rather, it requires the articulation of heterogeneous levels of analysis to grasp both its coherence and its ambiguities (see Appendix 1). In this respect, Henri Roorda figure provides a particularly fruitful basis for generating controversy in its formative sense. Moreover, he remains relatively underrepresented in widely accessible digital corpora, such as Wikipedia, particularly regarding his pedagogical thought. Preliminary experiments conducted with various GenAI reveal the production of biographical narratives that are generally smoothed, partial, and at times imprecise, in contrast with more stabilized outputs for better documented figures. Far from constituting a limitation, this characteristic enhances the didactic value of the instructional design: it renders visible the conditions under which GenAI statements are produced and opens a space for critical questioning regarding their epistemic status.


#jdh-cell(23)
Finally, the work conducted on Henri Roorda was situated within a specific academic and cultural context, namely, the commemorations marking the centenary of his death in 2025, which included student participation in a scholarly event (a conference organized by the University of Lausanne) and the preparation of a staged reading of his texts. This contextual anchoring made it possible to align the use of GenAI with broader pedagogical objectives, combining historical inquiry, source interpretation, and the critical discussion of generated outputs.


#jdh-cell(24)
//  #region 

We argue that controversies concerning the functioning of GenAI and the historical approach should enable the development of critical thinking. (Boisvert, 2000\; Boisvert, 2015) highlights the need to specify how to operationalise the critical thinking expected of learners. He emphasises the importance of distinguishing between abilities (specific cognitive skills for analysing, evaluating or reasoning), attitudes (ways of acting, such as open-mindedness, intellectual perseverance or a desire to be well informed) and strategies (ways of organising and regulating action such as comparing similar situations, developing criteria for evaluation or planning one's analytical approach). He also specifies that critical thinking requires knowledge of the subject under examination.

//  #endregion 


#jdh-cell(25)
In our case, this involves contextualising the two themes covered. The aim of this approach is to encourage students to question how the technique deployed by GenAI works and what actions are required in terms of historical, educational and professional approaches. Students will therefore examine how the GenAI works when it comes to reconstructing historical thinking or educational approaches and will put the GenAI outputs into perspective using a historical approach.


#jdh-cell(26)

#hermeneutics-block[
= Method <method>


#jdh-cell(27)

== A design approach <a-design-approach>


#jdh-cell(28)

A Design Based Research approach #cite(<barab_design-based_nodate>) enables us to design, implement and improve our training program. This method enables us to clarify and test our design hypotheses, as well as to design and improve our training program in an iterative process #cite(<perrin_hypotheses_2025>). As part of this approach, we therefore draw up design hypotheses that guide the design of our training program. The implementation of all or part of this program then enables us to test and revise our design hypotheses, or the way we operationalise them in the training program.


#jdh-cell(29)

To operationalise our approach and set up our exploratory research, we construct our design hypotheses with reference to #cite(<knibbe_concevoir_2016>). He proposes three parts: a) understanding or describing the phenomenon that we need to consider, namely the (potentially) instrumented activity of students, b) the characteristics of the programs that we can influence to guide the instrumented activity of students, and c) the expected effect on the instrumented activity of students. We therefore formulate our hypotheses as follows: a) given such phenomenon(s), b) by acting on such characteristic(s), c) we hope to obtain such effect(s).


#jdh-cell(30)

== Design hypotheses <design-hypotheses>


#jdh-cell(31)

As part of this design-oriented research, we are testing the following hypotheses:


#jdh-cell(32)

*Hypothesis 1:* a) Given the paradox for students of having to question the relevance of the generated texts while not being experts in the field, and given that a comparative approach allowing them to examine similarities and differences is one way of addressing this paradox, b) the training program aims to compare the results obtained using AI, the historical approach and the functioning of GenAI c) in order to promote the development of critical thinking, which consists of identifying different results and hypothesising about the origin of these differences.


#jdh-cell(33)

*Hypothesis 2:* a) Given that the history of education helps to foster a critical professional culture conducive to the analysis of continuities and discontinuities, b) if students write biographies of Roorda or trace the history of certain educational systems using GenAI, then compare these texts with scientific works and the historical approach (under the guidance of a specialist and through group interaction), c) then they will develop the ability to question and nuance the validity of the discourse generated by GenAI, which should lead them to recognise the limitations of using GenAI for historical reconstructions (but not only) and to adopt a more critical and reflective stance towards these tools.


#jdh-cell(34)

*Hypothesis 3:* a) Given that controversy promotes the ability to question the categories induced by technology (whether those of GenAI or those that formalise professional practice), b) controversies concerning the nature of texts generated by GenAI, when viewed in context and linking the functioning of GenAI to historical, pedagogical and professional practices, c) promote critical thinking that questions what enables us to judge the validity of the recommendations on professional practices proposed by the generated texts, doxas  and prescriptive texts.


#jdh-cell(35)

*Hypothesis 4:* Drawing on the distinction proposed  #cite(<compagno_notion_2025>), we consider that the outputs of GenAI systems primarily fall within a coherentist regime of truth (characteristic of LLMs), articulating coherentism and correspondentism (the latter being characteristic of human cognition), and grounded in the internal plausibility of statements with respect to the regularities of the training corpora. By contrast, historical inquiry combines interpretive coherence with a requirement of correspondence to sources, within an interactional and institutional framework in which the validity of statements is subject to discussion. Insofar as GenAI have only indirect and partial access to the world and, as #cite(<longo_empire_2025>) argue, invariants are constructed rather than given, the "truth" of their outputs remains, as such, non-explainable, whereas human truth claims depend on situated frameworks of perception and interpretation that must be understood in order to be accepted\; b) the confrontation, within a collective engaged in a historical method and attentive to the deontological requirements of the discipline, with the interpretation of a text generated by a generative AI system\; c) fosters the development of critical thinking, understood as the capacity to interrogate a produced text in light of relevant regimes of truth and to recognize the constructed, situated, and provisionally stabilized character of any claim to truth.


#jdh-cell(36)

Across these hypotheses, several outcomes are expected. After the teaching sequences, students will be able to identify the limitations, errors or simplifications present in texts generated by GenAI\; students will draw on scientific sources and elements of the historical method to support their critiques (comparison and analysis of primary sources, contextualisation of these sources using existing secondary literature on the subject). In the longer term, the following outcomes could also be expected: students will develop a broader critical and reflective stance towards AI-generated outputs, which will also enable them to question the concepts of truth and interpretation (by putting them into perspective with the concept of probability)\; students will recognise the specificities and value of the historical approach in relation to automatic reconstructions\; students will change their habits regarding the use of GenAI.


]


#jdh-cell(37)
== A training program <a-training-program>


#jdh-cell(38)
//  #region 

This research-oriented project involves designing, implementing and evaluating two sequences that form part of an advanced seminar offered as part of initial training (Bachelor's degree in primary education, Haute Ecole Pédagogique Vaud) for future primary school teachers in the canton of Vaud. This advanced seminar (BP53Apy) aims to take a critical and in-depth look at active teaching methods, their history and their use in classrooms today. Interest in these teaching methods today is justified by their role in building inclusive and learning-friendly school environments, as well as their continuing influence on contemporary teaching practices #cite(<GrootaersTilman2009>) #cite(<Vellas2022>) #cite(<Wagnon2019>) #cite(<Wagnon2021>).

//  #endregion 


#jdh-cell(39)
This seminar has several objectives, namely: to deepen knowledge of active teaching methods and their origins by adopting a historical approach\; to design a project that includes an active teaching method\; to project oneself into one's future classroom by envisaging a teaching sequence that includes active teaching.


#jdh-cell(40)
The students enrolled in this seminar are not specialists in the history of education. Although they have completed an introductory course in their first year of Bachelor, they are now in their third year and engaged in a professional training trajectory, which also includes the didactics of history with a view to teaching at the primary level. Their familiarity with historical inquiry therefore remains limited, which constitutes a structuring element of the proposed instructional design: the aim is not to train historians, but to place future teachers in a position to adopt a stance of inquiry, interpretation, and critical discussion of sources.


#jdh-cell(41)
In this context, this seminar provides a particularly relevant setting for introducing reflection on the uses of GenAI in education, and more specifically on the relationship between history of education and GenAI. It offers a conducive space to examine, through a collective and participatory analysis-of-practice approach, how these tools reshape the relationship to knowledge and prompt reflection on the regimes of truth associated with the texts they produce. The fact that students are not specialists further enhances the value of the design: when confronted with GenAI outputs in a domain they only partially master, they are led to make explicit their evaluative criteria, to question the validity of statements, and to develop a reflective stance.


#jdh-cell(42)
Finally, although the instructional design is situated within the field of the history of education, the issues it raises extend beyond this domain alone. The confrontation with GenAI outputs and the examination of the conditions under which knowledge claims are validated can be transposed to other disciplines, insofar as they involve critical engagement with digital tools, the relationship to knowledge, and the development of transversal professional competencies such as reflexivity and the capacity to problematize. In this respect, the proposed sequences exhibit potential for transferability beyond the teaching of history alone.


#jdh-cell(43)

#hermeneutics-block[
== Teaching sequences <teaching-sequences>


#jdh-cell(44)

Two three-hour teaching sequences were designed and implemented within a module taught over one semester at a rate of three hours per week (Appendix 2). The first was designed before the start of the module. The second was designed to complement the first. The design assumptions were reviewed and refined by the research team between the first and second sequences.


#jdh-cell(45)

The first sequence unfolded in five stages: 1) writing a biography of Henri Roorda using a GenAI\; 2) a collective discussion guided by historians of education\; 3) a collective comparison between the biographies generated by the GenAI and a biography of Henri Roorda reconstructed according to a historical method (Appendix 1)\; 4) the implementation of a historical approach aimed at clarifying Henri Roorda's pedagogical thought\; and 5) an objectification of AI uses in order to make explicit and foster the transfer of critical thinking.


#jdh-cell(46)

To engage students in a genuinely comparative process, they were explicitly asked to use different GenAI tools, freely chosen, rather than relying on a single tool. This choice was intended to make visible variations in outputs across systems and to avoid any naturalization of the results produced. As students had not received prior formal instruction on GenAI within the institutional framework, this initial phase also formed part of an exploration of their ordinary uses of these tools. This approach made it possible to work from actual practices while subjecting them to collective critical analysis.


]


#jdh-cell(47)
The comparison did not focus exclusively on outputs generated by GenAI tools, but also on their confrontation with a reference biography (Appendix 1) developed according to a historical method. This biography was reconstructed by a Master's student working specifically on Henri Roorda's pedagogical thought, under the supervision of the seminar teachers, both historians of education. It draws on a corpus of existing scholarly studies on Henri Roorda, as well as on an initial analysis of his pedagogical writings. Constructed according to explicit criteria (source-based work, contextualization, cross-referencing), this biography served as a basis for discussion.


#jdh-cell(48)
The second sequence unfolded in three stages: 1) the development of a descriptive sheet of an instructional device drawn from active pedagogies, using both GenAI and secondary literature\; 2) the implementation of a historical approach to trace the history of these instructional devices and to contrast AI-generated outputs with their uses in this context\; and 3) the objectification of AI uses in order to make explicit and foster the transfer of critical thinking.


#jdh-cell(49)
In both sequences, the objective was not to standardize the use of GenAI (for example, through technical instruction in prompting), but to create the conditions for critical distancing based on the confrontation of outputs, collective discussion, and the introduction of criteria derived from historical inquiry. This choice situates the use of GenAI within a broader reflection on the conditions of knowledge production and validation, rather than within a narrow logic of optimizing interactions with tools.


#jdh-cell(50)
== Participants <participants>


#jdh-cell(51)
This research was conducted during the autumn semester of 2025 at HEP Vaud. It was carried out by an interdisciplinary team active in the fields of educational history, educational engineering and technology sciences.


#jdh-cell(52)

#hermeneutics-block[
The audience for this research consists of a group of nine students (including two men, with an average age of 23) enrolled in this training seminar. The participants in this study reported that they regularly use GenAI tools, with 62% of them using them specifically for training purposes. In this context, GenAI tools are used to better understand or explore topics in greater depth (50%) or as a tool to save time (38%). The GenAI tool most used by our audience is ChatGPT. Most of the people involved use these GenAI tools several times a week. However, they do not consider themselves to be very proficient in GenAI tools, and their training in GenAI tools has mainly been self-taught or with the help of peers.


#jdh-cell(53)

== Data construction and analysis <data-construction-and-analysis>


#jdh-cell(54)

=== Participant observation <participant-observation>


#jdh-cell(55)

A participant observation approach was conducted by one of the authors involved in the training. This two-step approach #cite(<beaud_guide_2003>) consisted first of taking notes after each training session, adopting three complementary attitudes: a) avoiding preconceived tought through a game of proximity/distance, b) being sensitive to the needs of the students and the nature of the support offered by focusing on the variability of their actions, and c) establishing a horizon of expectation by recalling the training objectives and key points of the design hypotheses before the training, then setting them aside to welcome the unexpected. In a second stage, the notes were reread and supplemented based on the design assumptions. This approach made it possible to re-immerse oneself in the session, recall activity configurations, describe relevant elements and outline analysis trails.


#jdh-cell(56)

This participant observation is part of a research-training approach that combines three roles: trainer, designer and researcher #cite(<perrin_conception_2022>). The articulation of these three positions was made possible by drawing on the collective of trainers involved in the training to guide educational decisions, considering the ecology of the training, and on the collective of researchers to achieve the best compromises between the multiple constraints associated with the research-training approach. The articulation of these three positions made it possible to design the training program in a way that was consistent with its use #cite(<beguin_formes_2004>).


#jdh-cell(57)

=== Questionnaire <questionnaire>


#jdh-cell(58)

In addition, a questionnaire (Appendix 3) was designed to better understand what was significant for students in terms of integrating GenAI into a historical approach to critical thinking training. The aim was to better understand how the two training sequences influenced the relationship with GenAI, in terms of usage, representations and the ability to exercise constructive doubt when faced with the writings produced during the training.


#jdh-cell(59)

This questionnaire is based on an operationalisation table (Appendix 3) that explains the dimensions and indicators of critical thinking, namely the abilities, attitudes and strategies involved in critical thinking that questions the use of GenAI in the historical approach. It also includes a question allowing students to describe a significant situation from the seminar that enabled them to answer the other questions in the questionnaire. This questionnaire was completed by 8 out of 9 participants.


#jdh-cell(60)

Data analysis consisted of identifying correlations between responses to closed questions and content analysis #cite(<bardin_analyse_2001>) of responses to open questions. This made it possible to test the validity of the design hypotheses.


]


#jdh-cell(61)
= Results <results>


#jdh-cell(62)
We will organise the presentation of our results in three stages. These three stages correspond to the two teaching sequences, with a third stage dedicated to questioning the potential effects of our sequences on students' practices regarding the use of GenAI.


#jdh-cell(63)
As a reminder, during the first teaching sequence (03.10.2025), our objective was to confront students with constructive doubt. To do this, we first invited the group to use GenAI to reconstruct the biography of Henri Roorda. We then compared these reconstructions with a biography of the figure based on a cross-referenced study of several historical sources. To measure the impact of this activity on their critical thinking and reflexivity, we scheduled a discussion session, which was recorded and transcribed. Personal notes taken by one of the trainers involved in the sequence were used to supplement this data.


#jdh-cell(64)
Analysis of the verbatim transcripts of these exchanges revealed the following:


#jdh-cell(65)
Firstly, several students raised criticisms of the GenAI output. These criticisms included the inaccuracy, generalisation and incompleteness of the biographical reconstruction proposed by the GenAI. The portrait generated was described as "partially complete" (Student 3).


#jdh-cell(66)
//  #region 

Secondly, some students pointed out a difference between the way the GenAI carried out this reconstruction and the way it might have been done by someone who, like us, adopts a proven historical approach. In this regard, criticisms were raised about the GenAI ability to summarise, notably by stating that the GenAI "sometimes reads something and summarises it in a way that is not entirely how we would understand or summarise it" (Student 1). The inability of GenAI to offer " 'interference' with the text, thus removing 'the human side' " (Student 2) from the understanding of texts and their perspective, seems to be perceived as problematic by students. This highlights the tension between the coherentist approach to truth (specific to LLM) and an approach that articulates coherentism and correspondence (specific to humans) #cite(<compagno_notion_2025>) mentioned in the problem statement.

//  #endregion 


#jdh-cell(67)
Thirdly, although some students highlighted the benefits of using GenAI for this exercise, particularly in terms of saving time when conducting initial documentary research ("chat, give us a few of the sites he read, and then we can also go back to them, read what he wrote, and then form our own opinion", Student 1) and thus to facilitate an initial sorting of information ("it already gives us more information that we can process ourselves", Student 1), they also emphasised the importance of knowing the limitations of the tools deployed. As exemplified by one student, in the exercise in question, the tensions that run through Henri Roorda's biography do not appear in the biographical reconstructions carried out with GenAI. It is therefore necessary, according to the students, to adopt a critical eye, because "if we don't read between the lines of what it offers, we don't realise everything that was at stake behind it" (Student 2).


#jdh-cell(68)
During the discussion, these criticisms led the students to identify the limitations of using GenAI, which do not allow for reliable historical reconstruction. To address these limitations, the students raised the need to engage in collective reflection ("and so, it's true that I think it has limitations and it's important to talk about it because we don't talk about it enough here. And here we have concrete proof of what we have experienced", Student 2). They also mentioned the importance of being trained to identify these limitations ("And then you have to read between the lines, but if you've never been trained to obtain information other than through AI, you'll never have that information", Student 3). Finally, they also suggested ways to counter these limitations. These are part of a historical approach of criticism and comparison of sources ("So that also really explains why we need to look for sources other than just generators", Student 3).


#jdh-cell(69)
Analysis of the discussions shows that some of the students seem able to identify the limitations of GenAI (particularly in terms of inaccuracy, generalisation and lack of depth in the comments generated). Some students also seem to have compared the GenAI production process to the historical approach. They criticised GenAI productions and found ways to counter them by returning to the historical approach, in particular by emphasising the importance of comparing sources. Finally, some of the students recognised the need for better training and education to be able to identify the problematic elements that characterise the content generated by GenAI. This first sequence thus seems to confirm our initial design hypothesis: the comparative experience seems to have encouraged (or facilitated) the emergence of a critical stance towards GenAI.


#jdh-cell(70)
//  #regioneditable=true slideshow={"slide_type": ""} 

Our sequence, and particularly the support provided in adopting a historical approach, seems to have encouraged students' ability to nuance the validity of the content offered by GenAI (in this case, the reconstruction of Henri Roorda's biography), which supports our second design hypothesis. This confrontation also enabled students to highlight the generalisation of the statements made by the GenAI. It prompted them to use inductive categories of analysis to examine the GenAI output #cite(<perrin_relational_2024>, supplement: [pp. 50-52]), a dynamic that we mentioned in our third hypothesis. These same elements allowed students to grapple with the complexity of historical reconstruction, and in particular the importance of contextualising and comparing sources to embark on a quest for historical truth, which allows us to make a connection with our fourth hypothesis.

//  #endregion 


#jdh-cell(71)
//  #region editable=true slideshow={"slide_type": ""} 

Although the discussion was quite dynamic, as indicated in the trainer's notes, only two-thirds of the students participated actively. The attitude of the students who did not participate particularly led the trainer to question the relevance of the activity and the possibility of repeating the experience to involve the whole group in the discussion. These post-sequence reflections were discussed with the project group, which plans to set up a second sequence with the aim of creating a new opportunity for reflection on the issues surrounding the use of GenAI.

//  #endregion 


#jdh-cell(72)
As a reminder, the second sequence (10.10.2025), like the first, aims to confront students with constructive doubt. To do this, we invited the seminar group to use GenAI to trace the origins of a series of active teaching methods, such as field trips, free writing, workshops and work plans. In order to encourage a critical approach to the outputs of GenAI, while providing a clear framework for the activity, we gave the students the following instructions for creating descriptive sheets for these tools: "Use generative artificial intelligence (GenAI) to help you describe, document and analyse this tool, while taking a critical look at the information produced" while clarifying the objectives ("the aim of this activity is to understand the tool and assess the relevance of the contributions made by the GenAI used"). We then invited the students to compare the GenAI outputs with scientific studies on the concerned pedagogical tools under investigation. As in the first sequence, to measure the impact of this activity on their critical thinking and reflexivity, we scheduled a discussion session, which was recorded and transcribed. Here too, personal notes taken by one of the trainers involved in the sequence supplemented this data.


#jdh-cell(73)
Analysis of the verbatim transcripts of these exchanges revealed the following points.


#jdh-cell(74)
As in the first sequence, the students raised criticisms of the GenAI work. Among these criticisms we found again those concerning the imprecision and generalisations and the lack of contextualisation in the responses produced by the GenAI ("To say that 'workshops are widely used in primary education' is true today, but it is a generalisation: it depends greatly on the context, the teachers and the country", Student 4).


#jdh-cell(75)
During this discussion, the students once again highlighted the difference between an approach based on the analysis and comparison of different sources, on the one hand, and the way GenAI work, on the other. They highlighted the limitations of the responses generated by GenAI ("it will sequence the different sources, which aren't really sources, but just concepts it has found on the Internet. So that's a bit... In fact, it's very enumerative and very point by point", Student 2). This time, these elements are addressed by the students in an even more incisive manner, leading them to debate the issue more deeply, as shown by this statement: "So really, the fact that it doesn't have access to scientific data like we do, when we look for articles, when we compare the two, we realise that the answers are quite limited and, as she \[Student 3\] said, they're very general, they don't really go into the depth of the information. So, to get a general idea, I think it's good, it's quick, we don't need to open lots of websites, it gives us a bit of an overview. But if we look for more detail, I think that even when we ask specific questions, we never really get very comprehensive, very detailed answers" (Student 5).


#jdh-cell(76)
In this case too, the students mention the benefits of using GenAI, describing them as "time-saving" tools for performing a series of tasks such as sorting information. However, this time, these elements are nuanced by highlighting the limitations rather than the advantages of this "timesaving" strategy: "Finally, I don't think we could use ChatGPT alone to build a history of the methods we've seen today. But by comparing the information, we can still figure out what it's telling us that is correct. And what should we explore further by doing a little more scientific research? I think a mix of the two is good" (Student 5). The analysis of the verbatim transcripts therefore shows the adoption of a critical stance towards the outputs of GenAI. Indeed, the students raise a series of criticisms while identifying the errors and limitations of GenAI.


#jdh-cell(77)
During this discussion, the students gave the impression that they had consolidated their critical stance and were becoming increasingly adept at highlighting the limitations and conditions of use of GenAI. In our opinion, the following statement shows a greater awareness than in previous discussions: "AI proceeds by rapid synthesis, linking known figures and ideas without always reflecting the complexity of scientific debates. It emphasises points of consensus (cooperation, autonomy, differentiation) but smooths over historical conflicts or controversies. It produces a linear and simplified narrative, whereas scientific texts show a history of tensions, reinterpretations and institutional contexts. In short, AI constructs a rather popularised form of knowledge: useful for introducing a subject, but insufficient for grasping historical nuances" (Student 4).


#jdh-cell(78)
The overall analysis of this exchange points to a dynamic of progress in the development of a critical stance among students, who are demonstrating an increasingly nuanced understanding of the issues and limitations of GenAI, particularly regarding historical reconstruction. Their stance therefore seems to be increasingly reflective, particularly regarding the tension between pragmatic use (as a "timesaving" tool) and the epistemic limitations of AI-generated texts (simplifications, errors, generalisations, etc.).


#jdh-cell(79)
This second sequence seems to confirm our first and second hypotheses. The discussion also shows that the system designed and implemented during the session in question facilitated debate, which in turn helped to consolidate the students' critical thinking. This dynamic allows us to make a connection with our fourth hypothesis.


#jdh-cell(80)
Finally, the discourse analysis highlights the students' growing awareness of how GenAI work and their limitations in reconstructing historical truth ("we were really confronted with the reality of what ChatGPT brings us", Student 2). The highlighting of linear and simplified narratives, the omission of references and the emphasis on the complexity of the historian's method also allow us to make a connection with our fourth hypothesis.


#jdh-cell(81)
The notes taken by one of the trainers confirm this dynamic: even though student participation remains variable (with some students participating less than others), the discussion is perceived as more impactful and the debate and arguments are perceived as more incisive, leading to a greater awareness of the issues surrounding the use of GenAI. According to the trainer, this dynamic was made possible by better support during the activity (thanks to the creation of a roadmap with explicit questions aimed at guiding reflection step by step) and by more explicit supervision during the institutionalisation phase.


#jdh-cell(82)
After analysing the two teaching sequences, we will attempt to examine the potential effects of our sequences on students' practices regarding the use of GenAI. To do this, we will rely primarily on the students' responses to the questionnaire.


#jdh-cell(83)
In general, students say that the activities offered in the seminar helped them better understand how GenAI generates its responses (76%) and, above all, identify biases or limitations in GenAI outputs (100%) and develop a constructive scepticism towards the information generated (100%).


#jdh-cell(84)
Among the activities carried out, students identified the following as most helpful in adopting a critical stance: reconstructing the biography of Henri Roorda (50%) and reconstructing the origins of a pedagogical tool derived from active teaching methods (40%). On the other hand, comparing sources is rarely mentioned (10%). These choices are also confirmed when students are asked to think of a moment during the seminar when the use of a GenAI supported their thinking and, conversely, a moment when the GenAI hindered it. The responses provided show that three out of eight respondents mention the adoption of an approach requiring the comparison of several sources as necessary to counter the limitations of AI-generated content. When students are asked what they have learned about GenAI, some mention the lack of transparency of the data used to produce the responses and the veracity of those responses.


#jdh-cell(85)
Following our activities, some students said they now use GenAI differently and do so in a more critical and thoughtful manner (38%). Others said they use it differently without having changed their practices (25%). In both cases, what seems to have changed is mainly the fact that they now verify the answers provided by GenAI, by cross-referencing several sources.


#jdh-cell(86)
Other students do not believe they have changed the way they use GenAI (38%), explaining this stance by the fact that they already knew how they work.


#jdh-cell(87)
Overall, both the discussions and the responses provided in the questionnaire show that the activity devoted to Henri Roorda (and the reconstruction of his biography) is a recurring theme in the exchanges, which could suggest that it was a trigger for controversy. This recurrence shows not only the potential of the historical figure of Henri Roorda to provoke reasoned debate, but also that the history of education can be seen as a fertile ground for engaging students in the analysis of epistemic tensions related to the production and use of GenAI, highlighting the historical and methodological issues that characterise reconstructions (and, more generally, responses).


#jdh-cell(88)
= Discussion <discussion>


#jdh-cell(89)
This exploratory research opens reflection on several elements. Firstly, the system put in place has shown that the historical approach can be used as a tool for reflecting on the mechanisms of GenAI production and their limitations. In other words, the research results shown that, in the context of teacher training, the history of education provides fertile ground for collective reflection on the tensions between the probabilistic functioning of GenAI (and their production) and the requirements of the historical approach. This has enabled us to answer our first hypothesis.


#jdh-cell(90)
//  #regioneditable=true slideshow={"slide_type": ""} 

We acknowledge that our first hypothesis is broad. It is nonetheless non-trivial, as fostering critical thinking is not self-evident in a context where widely disseminated GenAI prioritize extreme usability #cite(<dilger_extreme_2006>). #cite(<albrecht-crane_thinking_2025>) highlights these issues in relation to the use of NotebookLM. We also recognize the need to further specify our Design-Based Research approach to make explicit our conjecture maps and research trajectories, particularly by clarifying how the learning environment supports mediating processes #cite(<sandoval_conjecture_2014>).

//  #endregion 


#jdh-cell(91)
//  #regioneditable=true slideshow={"slide_type": ""} 

Secondly, the fact that the sequence dedicated to the figure of Henri Roorda was used by students as a meaningful activity for reflecting on GenAI allowed us to emphasise that the history of education does not only play an illustrative (or even anecdotal) role, but that it is a catalyst for debate and controversy. In this regard, as the students' feedback shows, Henri Roorda's biography, marked by ideological and pedagogical tensions, among other things, lends itself well to highlighting what the reconstructions produced by the GenAI tend to smooth over (such as biographical tensions). The comparison between the narratives produced by GenAI and those reconstructed using a historical approach led students to question what had been simplified or even forgotten. Ultimately, focusing the first sequence on a historical figure such as Henri Roorda served as a catalyst: it helped to crystallise the emerging tensions between automated productions and historical reconstructions. This first sequence therefore had the merit of bringing into dialogue the epistemic issues related to reconstructions of the past and the professional and training issues related to the use of GenAI. Thus, the history of education is not only a subject to be taught, but also a lever for training reflective teachers who can question discourses, situating them and constructing a professional stance rooted in history, criticism and ethics #cite(<bandini_manifesto_2019>).

//  #endregion 


#jdh-cell(92)
We can therefore assert that history, and particularly the history of education, can be understood as an epistemological means of understanding technology. Indeed, the two sequences implemented transformed GenAI into an object of study and training, elevating it beyond its simple status as a 'timesaving' tool or a means of delegating work. After our sequences, we noticed that students continued to work with GenAI, but while trying to take a more critical and reflective approach.


#jdh-cell(93)
//  #region 

Our exploratory research allows us to formulate a fourth and final observation. The analysis of the sequence and of our own activity, carried out through observant participation #cite(<beaud_guide_2003>), highlighted the need to put in place conditions to encourage the emergence of controversy. In our case, this seems to have been encouraged by the trainers' supervision, the structuring of tasks and the creation of a shared space for discussion.

//  #endregion 


#jdh-cell(94)

#hermeneutics-block[
Our method may also be questioned. We adopted a design-based research (DBR) method, which aims to contribute both to the theorisation of training program and to improving their design #cite(<barab_design-based_nodate>). We attempted to clarify the theoretical propositions underlying the implementation profiles of our program #cite(<collins_design_2010>). To do this, we adopted a formulation of design hypotheses that articulates three propositions #cite(<knibbe_concevoir_2016>): a) given such phenomenon(s), b) by acting on such characteristic(s), c) we hope to obtain such effect(s).


#jdh-cell(95)

Our approach has enabled us to clarify some elements of a local theory articulating the characteristics of our system, the cognitive activity of students and the expected effect #cite(<gravemeijer_design_2013>). However, it must be part of a research trajectory #cite(<sandoval_conjecture_2014>) that allows us to structure iterations between cycles focused on a) proof of existence to verify the structure of our hypotheses, b) variations based on principle to refine implementation profiles, c) contextual variations to characterise implementation, and d) scaling to verify the learning ecology.


]


#jdh-cell(96)
In this research, we began to refine the implementation profiles. In particular, we highlighted two key points concerning the construction of critical thinking. The first distinguishes between criticism and limitation of a generated text. Criticism consists of identifying problematic generated texts, while limitation involves understanding why they are problematic. The identification of a limitation stems from a comparison between the text generated by AI and the text written by a historian on the same subject. We therefore emphasise that the comparison focuses on the product and not on the process of the historian's approach. However, we must qualify our interpretation. This comparison of products is made with the actors – including historians – who participate in the process of constructing truth.


#jdh-cell(97)
//  #region 

The second point concerns the relationship between the "actions of the historian", the use of GenAI and professional practice. We note the importance of the subject of historical analysis (the figure of Roorda and his reflections on classroom management) as a driver of critical thinking about the difference between text generated by AI and text written by a historian. It will be important to explain to students how a controversy arises between the past of the historical object and the present of the professional act. Our initial findings will therefore need to be corroborated by studies that articulate more precisely a) high-level conjectures (how to support the type of learning targeted), b) design conjectures (articulating the characteristics of the system and the mediations made possible by these characteristics) and c) theoretical conjectures (articulating the mediations and expected effects) #cite(<sandoval_conjecture_2014>).

//  #endregion 


#jdh-cell(98)
Several criticisms can therefore be raised. Firstly, our research is exploratory and takes place within a specific institutional framework, namely, an elective seminar with a limited number of students. Our results cannot therefore be generalised and must be interpreted within the context described above. Secondly, the trainer observed varying levels of student participation during discussions. The development of a critical stance may therefore not have affected the whole group, or at least not in a uniform and consistent manner. Thirdly, participant observation could also be seen as a limitation, because although we took every possible precaution, this approach may introduce interpretative bias. Finally, our study aimed to measure (or at least attempt to measure) the adoption of a critical stance over the course of a single semester. It therefore does not allow us to assess the potential impact of our teaching sequences on students over time and in other contexts, particularly professional ones.


#jdh-cell(99)
However, our research also has its strengths. Firstly, we can highlight an original link between the history of education and GenAI. Through our approach, we have established a unique dialogue between the historical approach and the critical analysis of GenAI. We have done so while exploring trails for thinking about the training of future teachers in GenAI in a context marked by a reconfiguration of access to knowledge. Secondly, to bring understanding trails to our problem, we have adopted a mixed methodological approach that requires us to step outside our respective fields of expertise and exchange perspectives. This brings us to our third and final strength: the interdisciplinary nature of our team, which brings together specialists in the history of education, philosophy, technology and engineering sciences, and in teacher training. This collaborative work forced us to clarify our respective approaches and to engage in dialogue about our usual approaches and analytical frameworks to co-construct a common language for addressing our research subject, which is also at the intersection of several disciplines. This process of clarification and constant confrontation was a powerful driver of scientific creativity, while opening original action trails to grasp the challenges of GenAI, the historical approach and professional practice.


#jdh-cell(102)
//  #region editable=true slideshow={"slide_type": ""} 

= Appendix <appendix>

//  #endregion 


#jdh-cell(103)
== The figure of Henri Roorda <the-figure-of-henri-roorda>


#jdh-cell(104)
Born on 30 November 1870 in Belgium, Henri Roorda arrived in Switzerland with his family and settled in the Lake Geneva region in 1872. He lived there until his suicide on 7 November 1925. Throughout his life, he questioned the place of pupils in the school system and practices that encouraged their activity.


#jdh-cell(105)
//  #regioneditable=true slideshow={"slide_type": ""} 

Influenced from an early age by his father's friends (including Pierre Kopotkine, Elisée Reclus and Ferdinand Domela Nieuwenhius), Henri Roorda built his educational philosophy on libertarian and anarchist principles #cite(<ausoni_roorda_2021>). He wrote several books, two of which were bestsellers: Le Pédagogue n'aime pas les enfants (The Teacher Does Not Like Children) #cite(<roorda_pedagogue_2017>) and Avant la grande Réforme de l'an 2000 (Before the Great Reform of 2000) #cite(<roorda_roseau_2023>). The first established his reputation and led readers to question and criticise the learning conditions of pupils at the time. The second seems to be more forward-looking, proposing actions and reflective approaches for teaching professionals. Far from seeking to produce scholarly texts or propose a single method, he based his reflections on observations drawn from his own professional experiences as a teacher in a girls' secondary school (1892), then at the Cantonal College and Classical Gymnasium in Lausanne (1905).

//  #endregion 


#jdh-cell(106)
//  #regioneditable=true slideshow={"slide_type": ""} 

Henri Roorda often compares children to defendants\; "and because teachers adopt the tone and methods of judges from day one, pupils naturally take on the attitude of defendants" #cite(<roorda_mon_1926>), which, paradoxically, is never a central concern for schoolteachers. Teachers certainly have limited scope for action, imposed by the legislator, but they nevertheless have some room for manoeuvre (promoting the interests of pupils and learning from their mistakes, integrating "useful knowledge", intellectual integrity, etc.), and it is precisely this scope for action that Roorda draws our attention to: he does not seek to reform the school, but to teach in a different way. This translates into a desire to make children happier by motivating and surprising them, which would make them more interested and, as a result, more involved in their learning, which can only improve.

//  #endregion 


#jdh-cell(107)
//  #regioneditable=true slideshow={"slide_type": ""} 

His commitment to change did not stop there. Roorda also helped to write the Declaration of Principles of the Ferrer School in Lausanne. However, no doubt for fear of losing his job, he refrained from becoming more involved. This tension between the need to be active in a system he denounced was summed up in this letter to his friend Amédée Dubois: "Two hours in the office does not prevent one from being free in one's thoughts and actions. Unless one is rich, one must think twice before giving up one's salary. Being forced to earn a living the hard way is what takes away all freedom" (letter to Amédée Dunois, quoted by #cite(<ausoni_henri_2025>, supplement: [p. 57]).

//  #endregion 


#jdh-cell(108)
//  #regioneditable=true slideshow={"slide_type": ""} 

The fear of losing his livelihood undoubtedly contributed to his use of the pseudonym Balthazar when writing some 700 columns in various regional newspapers, some of which were very radical. This persona allowed him to express his verve, his humorous creativity and his thoughts more freely. Balthazar became such an important part of his life that he signed his last work, "Mon suicide" \[1925\] under both names #cite(<ausoni_henri_2025>). It should be noted that here again, Henri Roorda, ahead of his time, explored themes that are still sensitive today, such as human value, freedom to love, but above all, freedom to die.

//  #endregion 


#jdh-cell(109)
//  #regioneditable=true slideshow={"slide_type": ""} 

His writings do not seem so far removed from our current concerns as teachers and educators. If we consider our questions about the presence and use of technology in education and the colossal amounts of knowledge available via the internet or GenAI, they seem to echo the "Encyclopaedic Offices where the curious would find all the information they desire" #cite(<roorda_pedagogue_2017>, supplement: [p. 28]) that Roorda described more than 100 years ago. As Alain Ausoni mentions at the end of his 2021 article, we will never stop Roordaring.

//  #endregion 


#jdh-cell(110)

#hermeneutics-block[
== Teaching sequence 03.10.2025 <teaching-sequence-03-10-2025>

#show figure: set block(breakable: breakableDefault)
#figure([
#jdh-table-enter(hidden-rows: 0, hidden-cols: 0)
#jdh-table-shell[
#let jdh-ts = jdh-table-style(header-rows: 1, hidden-rows: 0, data-rows: 4)
#tablex(columns: (14fr, 36fr, 36fr, 14fr), header-rows: 1, repeat-header: true, ..jdh-ts,
[Activities],
[Objectives],
[Approach],
[Comments],
[1],
[Writing a biography of Roorda with the GenAI.],
[Developing a biography using AI],
[Collecting works for analysis],
[2],
[Group discussion led by a specialist historian.  Group comparison of the scientific biographies generated by the GenAI and those reconstructed using the historian’s method],
[Use of sources  Supported argumentation  Social interaction and co-construction  Comparative analysis  Critical questioning  Detection of errors/inaccuracies],
[],
[3],
[Deepening understanding of Roorda’s educational philosophy through reading and analysis of Roorda’s texts],
[Use of sources  Supported argumentation  Social interaction and co-construction  Comparative analysis  Critical questioning],
[],
[4],
[Objectification of GenAI uses],
[Reflexivity  Transfer of learning  Critical distance],
[],
)
]
#jdh-table-leave()
],
  caption: [
Teaching sequence 03.10.2025
],
  kind: "table",
  supplement: [Table],
) <table:sequence>


#jdh-cell(112)

== Teaching sequence 10.10.2025 <teaching-sequence-10-10-2025>

#show figure: set block(breakable: breakableDefault)
#figure([
#jdh-table-enter(hidden-rows: 0, hidden-cols: 0)
#jdh-table-shell[
#let jdh-ts = jdh-table-style(header-rows: 1, hidden-rows: 0, data-rows: 3)
#tablex(columns: (14fr, 35fr, 38fr, 14fr), header-rows: 1, repeat-header: true, ..jdh-ts,
[Activities],
[Objectives],
[Approach],
[Comments],
[1],
[Understanding the principles of an educational approach based on active learning methods],
[Developing a passport form using AI and secondary literature],
[Collecting work for analysis],
[2],
[Group discussion led by the trainer],
[Mobilisation of sources Supported argumentation Social interaction and co-construction Comparative analysis Critical questioning Detection of errors/inaccuracies],
[],
[3],
[Objectivity regarding the uses of GenAI],
[Reflexivity Transfer of learning Critical distance],
[],
)
]
#jdh-table-leave()
],
  caption: [
Teaching sequence 10.10.2025
],
  kind: "table",
  supplement: [Table],
) <table:sequence-2>


#jdh-cell(114)

== Questionnaire

*PART I – General Information* \
_(Objective: collect general information)_

*1. Age:*

*2. Gender:*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Female
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Male
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other / Prefer not to say

*3. In which context(s) do you use generative AI?* \
_(multiple answers possible)_

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)For my studies (writing, rephrasing, summarizing, preparing assignments, etc.)
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)For my work
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)For personal use (curiosity, creativity, leisure, etc.)
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

*4. Which generative AI tools do you use most often?* \
_(multiple answers possible)_

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)ChatGPT
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Copilot
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Gemini
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Claude
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Mistral
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)None
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

*5. How often do you currently use generative AI?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Every day
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Several times a week
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Occasionally
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Rarely / never

*6. Which of the following statements best describes you?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)I use generative AI as practical tools to save time.
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)I use generative AI to help me understand or explore certain topics.
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)I am cautious about generative AI and prefer not to use them without verification.
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)I am not yet sure how to use them in a relevant way.

*7. How would you rate your overall level of digital proficiency?* \
_(1 = very low, 5 = very high)_

*8. Have you ever received training on artificial intelligence (AI or generative AI)?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Yes, formally (course, workshop, etc.)
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Yes, informally (self-training, tutorials, etc.)
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)No

*9. What were your main motivations for using (or not using) generative AI before our discussions/sequences?* \
arrow.r _Open-ended response_

#line(length: 100%, stroke: gray)

*PART II – Perceptions and stance toward generative AI* \
_(Objective: assess perceptions and stance toward generative AI)_

*1. When you think about generative AI, what words or ideas come to mind spontaneously?* \
arrow.r _Open-ended response_

*2. Which statement best reflects your current opinion about generative AI?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Neutral and objective tools
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Useful tools that require critical vigilance
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Potentially dangerous tools (misinformation, dependency, etc.)
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

*3. Before our sessions, were you aware that generative AI produces reconstructions of reality influenced by its training data?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Yes, completely
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Somewhat
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Not really
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Not at all

*4. How much trust did you place in the answers produced by generative AI before the training?* \
_(1 = no trust at all, 5 = full trust)_

#line(length: 100%, stroke: gray)

*PART III – Perceived effects of the sessions* \
_(Objective: measure the perceived effects of our seminars)_

*1. Did the activities carried out during our seminars help you to:* \
_(Check the most appropriate answer for each statement)_

#tablex(columns: 5, header-rows: 1, repeat-header: true, ..tableStyle, ..columnStyle,
[
*Statement*
],
[
*Yes, completely*
],
[
*Rather yes*
],
[
*Rather no*
],
[
*Not at all*
],
[
...better understand how generative AI produces its responses?
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
...identify biases or limitations in AI outputs?
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
...develop a constructive attitude of doubt toward generated information?
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
)
*2. Which of the proposed activities helped you most to adopt a critical stance?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Analysis of historical sources with AI
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Comparison between texts produced by AI and by humans
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Collective discussions
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

*3. What did you discover or understand that was new about generative AI thanks to this approach?* \
arrow.r _Open-ended response_

*4. After this experience, do you feel that you use generative AI differently?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Yes, in a more critical way
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Yes, but without major changes in my practices
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)No, not really
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)No, I use them less / not at all

*5. Today, how would you describe your level of trust in generative AI outputs?* \
_(1 = no trust at all, 5 = full trust)_

*6. What role do you think generative AI should play in tertiary education (HEP, University, etc.)?*

- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Tool for support and reflection
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Support for training critical thinking
- #box(width: 0.65em, height: 0.65em, stroke: 0.5pt, baseline: 0.05em)#h(0.4em)Other: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

*7. Statements* _(1 = strongly disagree, 5 = strongly agree)_

#tablex(columns: 6, header-rows: 1, repeat-header: true, ..tableStyle, ..columnStyle,
[
*Statement*
],
[
*1*
],
[
*2*
],
[
*3*
],
[
*4*
],
[
*5*
],
[
I spontaneously question the sources of information produced by generative AI.
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
I compare AI-generated answers with other sources before accepting them.
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
I consider that AI outputs reflect human and cultural choices.
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
I feel able to explain to others why AI-generated answers should be questioned.
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
[
\[ \]
],
)


#jdh-cell(116)

== Operationalisation table <operationalisation-table>

#show figure: set block(breakable: breakableDefault)
#figure([
#jdh-table-enter(hidden-rows: 0, hidden-cols: 0)
#jdh-table-shell[
#let jdh-ts = jdh-table-style(header-rows: 1, hidden-rows: 0, data-rows: 2)
#tablex(columns: (15fr, 43fr, 43fr), header-rows: 1, repeat-header: true, ..jdh-ts,
[Concept],
[Indicator],
[Data Collection Tool],
[Critical Thinking],
[- Number and relevance of critiques identified by students   - Students’ ability to identify factual errors or simplifications in the text generated by AIs],
[- Audio/video recording   - Students’ written traces   - Post-sequence questionnaire administered to students   - Optionally: interviews?   - Optionally: logbook of the trainers involved in the sequence?],
[Reflexivity],
[- Evolution of students’ discourse regarding the use of AIs before/after the activity   - Ability to articulate the limits and conditions of AI use   - Use of scientific references   - Argumentation based on historical methodology],
[- Audio/video recording   - Students’ written traces   - Post-sequence questionnaire administered to students   - Optionally: interviews?   - Optionally: logbook of the trainers involved in the sequence?],
)
]
#jdh-table-leave()
],
  caption: [
Operationalisation table
],
  kind: "table",
  supplement: [Table],
) <table:operationalisation>


]

#jdh-bibliography(read("main.bib"), title: text(10pt, "References"), style: "apa")
