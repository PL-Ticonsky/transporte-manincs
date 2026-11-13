function BrandMark() {
  return (
    <span className="brand-mark" aria-hidden="true">
      <svg viewBox="0 0 40 40" fill="none">
        <path d="M9 28V13h7.5l4 8H31v7H9Z" stroke="currentColor" strokeWidth="2.2" strokeLinejoin="round" />
        <path d="M9 22h11.5M24 14h5" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" />
        <circle cx="15" cy="29" r="2.5" fill="currentColor" />
        <circle cx="27" cy="29" r="2.5" fill="currentColor" />
      </svg>
    </span>
  )
}

function RouteGraphic() {
  return (
    <div className="route-graphic" aria-hidden="true">
      <svg viewBox="0 0 580 340" fill="none" preserveAspectRatio="xMidYMid meet">
        <path className="route-back" d="M28 278C90 280 90 150 183 165S245 274 325 232 397 68 544 56" />
        <path className="route-front" d="M28 278C90 280 90 150 183 165S245 274 325 232 397 68 544 56" />
        <circle className="route-halo" cx="28" cy="278" r="23" />
        <circle className="route-point" cx="28" cy="278" r="8" />
        <circle className="route-halo" cx="325" cy="232" r="23" />
        <circle className="route-point" cx="325" cy="232" r="8" />
        <circle className="route-halo" cx="544" cy="56" r="31" />
        <circle className="route-end" cx="544" cy="56" r="11" />
      </svg>
      <span className="route-label route-label-start">Origen</span>
      <span className="route-label route-label-end">Destino</span>
    </div>
  )
}

export default function LoginPage() {
  return (
    <main className="login-page">
      <section className="story-panel" aria-label="Transporte Manints">
        <div className="story-content">
          <div className="brand">
            <BrandMark />
            <span className="brand-name">Transporte<br /><strong>Manints</strong></span>
          </div>

          <div className="story-copy">
            <span className="eyebrow"><span className="eyebrow-line" /> PLATAFORMA DE GESTIÓN</span>
            <h1>Tu operación,<br /><em>en movimiento.</em></h1>
            <p>Un espacio para conectar las personas, las rutas y cada paso del transporte.</p>
          </div>

          <RouteGraphic />
          <p className="story-footer">Transporte Manints · Gestión de transporte</p>
        </div>
      </section>

      <section className="access-panel" aria-labelledby="login-title">
        <div className="access-topline"><span className="status-dot" /> ACCESO A LA PLATAFORMA</div>
        <div className="access-content">
          <div className="form-heading">
            <span className="form-kicker">BIENVENIDO</span>
            <h2 id="login-title">Inicia sesión</h2>
            <p>Ingresa tu cédula y contraseña para acceder a tu espacio de trabajo.</p>
          </div>

          <form className="login-form" onSubmit={(event) => event.preventDefault()}>
            <div className="field">
              <label htmlFor="cedula">Cédula</label>
              <div className="input-shell">
                <svg viewBox="0 0 24 24" fill="none" aria-hidden="true">
                  <rect x="3.5" y="5" width="17" height="14" rx="2.5" stroke="currentColor" strokeWidth="1.7" />
                  <circle cx="8.7" cy="11" r="1.7" stroke="currentColor" strokeWidth="1.5" />
                  <path d="M6.5 15.4c.5-1.2 1.3-1.8 2.2-1.8s1.7.6 2.2 1.8M13.5 10h4M13.5 13.4h4" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" />
                </svg>
                <input id="cedula" name="cedula" type="text" inputMode="numeric" autoComplete="username" maxLength={10} placeholder="Número de cédula" />
              </div>
            </div>

            <div className="field">
              <label htmlFor="contrasena">Contraseña</label>
              <div className="input-shell">
                <svg viewBox="0 0 24 24" fill="none" aria-hidden="true">
                  <rect x="5" y="10.5" width="14" height="10" rx="2" stroke="currentColor" strokeWidth="1.7" />
                  <path d="M8 10.5V7a4 4 0 0 1 8 0v3.5" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" />
                </svg>
                <input id="contrasena" name="contrasena" type="password" autoComplete="current-password" placeholder="Ingresa tu contraseña" />
              </div>
            </div>

            <button className="submit-button" type="submit" disabled aria-describedby="access-note">
              Ingresar
              <svg viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M4 12h15m-6-6 6 6-6 6" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" /></svg>
            </button>
            <p className="access-note" id="access-note">El acceso estará disponible próximamente.</p>
          </form>
        </div>
        <div className="access-footer">Transporte Manints</div>
      </section>
    </main>
  )
}
