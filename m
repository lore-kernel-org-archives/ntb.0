Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007460;
	b=mfTAlg30+uUj8kauFU/ca2YG2v3DLaltM7YmhkO7Cp4tT6M+VlkzLNwpZ7GL2ity4ODB
	 NdozChl5o7zEEyI/dhWA+QtaR+CYhwPzLD3Chm11FkyBL5hm8JQZm4SyTHRtpIL6NtOc1
	 gT4+r85y+5Q5OTXSqO6iECxR5L8nKVLlrAOGRmuLiUGNXHPgnmgNC8jNUt2HBlAVUHIzb
	 YdVjaDQL6qenn2le4zkguTzRF7FHPp/rybScOqXeRbEiaN4r96z6G/5SHQ9Mzxwd+fqnW
	 /O99IoC5NzFqRg76jco4Et4seL8rUbMTfI9iEllif27q/qCVE9WRo0Ww2eILxD7jqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=02grEKlzyAMIUVHspVsHpF/UEsNWJyvkELFGq3x+JD4=;
	b=Gx90RPCnlAA+H/fSA/zGF+io/+qmHuEhubEVCyQpyWT2sSUODHl4AniYZBzHOt11Mwhy
	 KIG6IJJRJcBWLTlvRXkFhIKp3SgEnx9m4yhtE5OWdbsahpws3qBD/oNVo9YLNKLEHJJ3G
	 d15N3cVzk8telvf3FjPhybYRx0fwwNWUbEQ8R8uQYF7W1pr5nS7mexnylJUuun2ZVgApr
	 lQWbnBUT1j/JanbLxOPMiEAkqGfcHG1DnDnlLaKjOiTHuEXzjL79Ruj4+PkVWlvx6XUu5
	 27oYD5rtf8r4KwO59t4vM9ZzSEGlV+x92L+apAFzwkKHsep04mI+zXnmI7imC6vE+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcBp+VBW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E19B606A31A;
	Fri, 11 Dec 2026 16:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcBp+VBW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30581F01563;
	Fri, 11 Dec 2026 16:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007459;
	bh=02grEKlzyAMIUVHspVsHpF/UEsNWJyvkELFGq3x+JD4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mcBp+VBWubMKwBv+AI8O0Z8s0zCpK9fgDecQbHjZuNExkjsYTT5BsMmeUC0VLmSdK
	 0cKuWTRxJjCI0Gm4nZxzEV8fyrA7ZvJmu87XEO/k7VZ56rH/ne+qoTkOM/C+OkZ1DP
	 1JbZ9ZcGYw5VBASCLfsiPrIiJo6NH4EBPm3qCwXlz1p6lZ343tdPRcZyyHR/wm+lHy
	 aSsjmHNeeDp+qoOnJxvJtUxHYeQuahwXJWZrh5gaj5p7uVB1OKlMGysh0vaNmqppkf
	 IAiqE+1TlREXAElbSsvQxDqkRn8jrhJykhYr2G9zYoAqHe+UvrQolLATn/zX2C1qT5
	 n+PN46Rng+1Hg==
Message-ID: <sashiko-outbox-264000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/12] PCI: endpoint: pci-epf-ntb: Order cmd_handler
 start and stop across both EPC interfaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, ntb@lists.linux.dev, linux-pci@vger.kernel.org
In-Reply-To: <20261211162734.32596-4-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-4-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:44:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: endpoint: redundant cancel_delayed_work_sync() and stale
  kernel-doc
--

commit c99a07c4ef4405c3ed00d5a8d552a9dda04c5909
Author: Lee Jones <lee@kernel.org>

PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across both EP=
C interfaces

This commit moves cmd_handler queuing out of epf_ntb_epc_init_interface()
into epf_ntb_epc_init() after both EPC interfaces are initialized, and
cancels cmd_handler on both interfaces in epf_ntb_epc_cleanup() before
tearing down either interface.

> diff --git a/drivers/pci/endpoint/functions/pci-epf-ntb.c b/drivers/pci/e=
ndpoint/functions/pci-epf-ntb.c
> index 39f22c5145c28..d918d050b68c1 100644
> --- a/drivers/pci/endpoint/functions/pci-epf-ntb.c
> +++ b/drivers/pci/endpoint/functions/pci-epf-ntb.c
> @@ -1722,7 +1722,6 @@ static int epf_ntb_epc_init_interface(struct epf_nt=
b *ntb,
>  	}
> =20
>  	INIT_DELAYED_WORK(&ntb->epc[type]->cmd_handler, epf_ntb_cmd_handler);
> -	queue_work(kpcintb_workqueue, &ntb->epc[type]->cmd_handler.work);
> =20
>  	return 0;
> =20
> @@ -1770,6 +1769,11 @@ static void epf_ntb_epc_cleanup(struct epf_ntb *nt=
b)
>  {
>  	enum pci_epc_interface_type type;
> =20
> +	for (type =3D PRIMARY_INTERFACE; type <=3D SECONDARY_INTERFACE; type++)=
 {
> +		if (ntb->epc[type])
> +			cancel_delayed_work_sync(&ntb->epc[type]->cmd_handler);
> +	}
> +
>  	for (type =3D PRIMARY_INTERFACE; type <=3D SECONDARY_INTERFACE; type++)
>  		epf_ntb_epc_cleanup_interface(ntb, type);
>  }

[Severity: Low]
Can the cancel_delayed_work_sync(&ntb_epc->cmd_handler) call in
epf_ntb_epc_cleanup_interface() be removed now?

Its only callers are epf_ntb_epc_cleanup(), which now cancels cmd_handler
for both interfaces immediately beforehand, and the err_init_type path in
epf_ntb_epc_init(), which runs before queue_work() is ever called.

Also, the kernel-doc comment on epf_ntb_epc_init_interface() still states
that it starts the workqueue to check for commands from the host, which no
longer matches the implementation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162734.3259=
6-1-lee@kernel.org?part=3D3
