\# NP Centric Data Prep



Research scripts (`scripts/`) and PostgreSQL queries (`sql/`) used to prepare the NP Centric dataset. This includes computation of 3D local coordinates, generation of cluster statistics and mesh buffers, and population of  the database for NPCentricDB. These files document the sequential data preparation workflow used for this project and should not be considered as a packaged software library like The CURgATOR pipeline.



\## Workflow Execution Order



| Step | Environment | File / Action | Description \& Notes |

| :--- | :--- | :--- | :--- |

| \*\*1\*\* | Python | `scripts/01 - NPC Clustering.ipynb` | Initial data preparation step. |

| \*\*2\*\* | Python | `scripts/02 - NPC Local Coordinates.ipynb` | Second sequential Python step. |

| \*\*3\*\* | Python | `scripts/03 - NPC Coordinate Integrity.ipynb` | Third sequential Python step. |

| \*\*4\*\* | Python | `scripts/04\_\*.ipynb` | Fourth sequential Python step. |

| \*\*5\*\* | Python | `scripts/05\_\*.ipynb` | Fifth sequential Python step. |

| \*\*6\*\* | Python | `scripts/06\_\*.ipynb` | Final Python step before loading into PostgreSQL. |

| \*\*7\*\* | PostgreSQL | `sql/01\_\*.sql` | Initial database/schema setup before importing the main CSV. |

| \*\*8\*\* | GUI Import | pgAdmin 4 (PostgreSQL 18) | Import the main CSV using the pgAdmin 4 GUI for PostgreSQL 18. |

| \*\*9\*\* | PostgreSQL | `sql/02\_\*.sql` | Second SQL query. |

| \*\*10\*\* | PostgreSQL | `sql/03\_\*.sql` | Third SQL query. |

| \*\*11\*\* | PostgreSQL | `sql/04\_\*.sql` | Fourth SQL query. |

| \*\*12\*\* | PostgreSQL | `sql/05\_\*.sql` | Fifth SQL query. |

| \*\*13\*\* | PostgreSQL | `sql/06\_\*.sql` | Sixth SQL query. |

| \*\*14\*\* | PostgreSQL | `sql/07\_\*.sql` | Seventh SQL query. |

| \*\*15\*\* | PostgreSQL | `sql/08\_\*.sql` | Eighth SQL query (completes initial PostgreSQL setup, NP Centric IDs, `xyz` cube column, cluster stats, and averaged density for normals and colors). |

| \*\*16\*\* | Python | `scripts/07\_\*.ipynb` | Binary transform for lighter visualization rendering. No manual export of the `cluster\_meshes` table is needed—running Script 7 handles this directly. |

| \*\*17\*\* | PostgreSQL | `sql/09\_\*.sql` | Ninth SQL query. |

| \*\*18\*\* | PostgreSQL | `sql/10\_\*.sql` | Tenth SQL query. |

| \*\*19\*\* | Python | `scripts/08\_\*.ipynb` | Eighth sequential Python step. |

| \*\*20\*\* | PostgreSQL | `sql/11\_\*.sql` | Eleventh SQL query; should yield `0`, indicating 0 entries missing global coordinates. |

| \*\*21\*\* | Export | PostgreSQL `compound\_master` | Export the current state of `compound\_master` and use it as the input for Script 9. |

| \*\*22\*\* | Python | `scripts/09\_\*.ipynb` | Ninth sequential Python step (uses exported `compound\_master`). |

| \*\*23\*\* | Python | `scripts/10\_\*.ipynb` | Tenth sequential Python step. |

| \*\*24\*\* | PostgreSQL | `sql/12\_\*.sql` | Twelfth SQL query; after this step, import the output from Script 10 into PostgreSQL using the same pgAdmin 4 GUI workflow used after SQL 1. |

| \*\*25\*\* | PostgreSQL | `sql/13\_\*.sql` | Thirteenth SQL query. |

| \*\*26\*\* | PostgreSQL | `sql/14\_\*.sql` | Fourteenth SQL query. |

| \*\*27\*\* | PostgreSQL | `sql/15\_\*.sql` | Fifteenth SQL query; like SQL 11, should yield `0`. |



\## License



This project is licensed under the MIT License — see the \[LICENSE](LICENSE) file for details.



\## Cite This Work



If you use this workflow or code in your research, please cite the repository (and the associated publication/Zenodo archive once available):



\*\*Software / Repository:\*\*

> White, V. J.; Luesch, H. \*NPCentric Data Prep\* (Version 0.1.0) \[Software]. GitHub, 2026. https://github.com/vincentjwhite/<REPO\_NAME>



```bibtex

@software{white\_2026\_npcentric\_dataprep,

&#x20; author       = {White, Vincent J. and Luesch, Hendrik},

&#x20; title        = {NPCentric Data Prep},

&#x20; year         = {2026},

&#x20; publisher    = {GitHub},

&#x20; url          = {\[https://github.com/vincentjwhite/](https://github.com/vincentjwhite/)<REPO\_NAME>}

}

