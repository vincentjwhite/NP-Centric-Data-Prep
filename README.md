# NP Centric Data Prep

Notebooks (`scripts/`) and PostgreSQL queries (`sql/`) used to prepare the NP Centric dataset for the NPCentricDB visualization, covering clustering, 3D local and global coordinate generation, cluster statistics, density calculations, and binary mesh buffers. These files document this project's sequential data preparation workflow rather than serving as a packaged software library like CURgATOR.

Before running any notebook or query, update local file paths, database connection parameters, and chunk/batch sizes to match your environment.

## Workflow Execution Order

| Step | Environment | File / Action | Description & Notes |
| :--- | :--- | :--- | :--- |
| **1** | Python | `scripts/01 - NPC Clustering.ipynb` | Initial clustering and data preparation step. |
| **2** | Python | `scripts/02 - NPC Local Coordinates.ipynb` | Computes 3D local coordinates. |
| **3** | Python | `scripts/03 - NPC Coordinate Integrity.ipynb` | Validates coordinate integrity. |
| **4** | Python | `scripts/04_*.ipynb` | Fourth sequential Python step. |
| **5** | Python | `scripts/05_*.ipynb` | Fifth sequential Python step. |
| **6** | Python | `scripts/06_*.ipynb` | Final Python step before loading into PostgreSQL. |
| **7** | PostgreSQL | `sql/01_*.sql` | Initial database/schema setup before importing the main CSV. |
| **8** | GUI Import | pgAdmin 4 (PostgreSQL 18) | Import the main CSV via the pgAdmin 4 GUI for PostgreSQL 18. |
| **9** | PostgreSQL | `sql/02_*.sql` | Second SQL query. |
| **10** | PostgreSQL | `sql/03_*.sql` | Third SQL query. |
| **11** | PostgreSQL | `sql/04_*.sql` | Fourth SQL query. |
| **12** | PostgreSQL | `sql/05_*.sql` | Fifth SQL query. |
| **13** | PostgreSQL | `sql/06_*.sql` | Sixth SQL query. |
| **14** | PostgreSQL | `sql/07_*.sql` | Seventh SQL query. |
| **15** | PostgreSQL | `sql/08_*.sql` | Completes initial PostgreSQL setup, NP Centric IDs, `xyz` cube column, cluster stats, and averaged density for normals and colors. |
| **16** | Python | `scripts/07_*.ipynb` | Binary mesh transformation for visualization rendering; writes directly without a manual `cluster_meshes` export. |
| **17** | PostgreSQL | `sql/09_*.sql` | Ninth SQL query. |
| **18** | PostgreSQL | `sql/10_*.sql` | Tenth SQL query. |
| **19** | Python | `scripts/08_*.ipynb` | Eighth sequential Python step. |
| **20** | PostgreSQL | `sql/11_*.sql` | Eleventh SQL query; expected result is `0` (zero entries missing global coordinates). |
| **21** | Export | PostgreSQL `compound_master` | Export current `compound_master` data for use as input to Script 9. |
| **22** | Python | `scripts/09_*.ipynb` | Ninth sequential Python step (uses exported `compound_master`). |
| **23** | Python | `scripts/10_*.ipynb` | Tenth sequential Python step. |
| **24** | PostgreSQL | `sql/12_*.sql` | Twelfth SQL query; then import Script 10 output via the pgAdmin 4 GUI workflow used after SQL 1. |
| **25** | PostgreSQL | `sql/13_*.sql` | Thirteenth SQL query. |
| **26** | PostgreSQL | `sql/14_*.sql` | Fourteenth SQL query. |
| **27** | PostgreSQL | `sql/15_*.sql` | Fifteenth SQL query; expected result is `0` (matching the check in SQL 11). |

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

## Cite This Work

If you use this workflow or code in your research, please cite the repository (and the associated publication or Zenodo archive once available):

**Software / Repository:**
> White, V. J.; Luesch, H. *NPCentric Data Prep* (Version 0.1.0) [Software]. GitHub, 2026. https://github.com/vincentjwhite/NP-Centric-Data-Prep

```bibtex
@software{white_2026_npcentric_dataprep,
  author       = {White, Vincent J. and Luesch, Hendrik},
  title        = {NPCentric Data Prep},
  year         = {2026},
  publisher    = {GitHub},
  url          = {[https://github.com/vincentjwhite/NP-Centric-Data-Prep](https://github.com/vincentjwhite/NP-Centric-Data-Prep)}
}