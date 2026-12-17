Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539046;
	b=tJn35mMvdAp0aMZZGg+MOWNMx/d1UwzwqAR3IkjtT87JgHD1AOzRvTNgRab65s+SDRKi
	 7dNsgXCmiJMER98ZhOSjIGSKRezi8Q2Bi1r92F8oMtGZ1u5qzU8RctgDXPyKNtNi/vhLe
	 7sQ5A4hBOUHbbTg9uGgxiikdle6Ko23ANWsymDR0oFN0rEddGYQC6V0887kSxBm5a2WpI
	 iCPmgXG5zlePQseVe3BjT1TR+VS7DnH5JecRU7wL55VteRef2B58jpaFrNe3fr/AkxwB4
	 hRFJnMfb/RXJ0dhf1e2zuGsUulU4R7+Wmo5+sFBRLIDEsymNQVxFOY6awBCWoPJxCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UiQxeQEq9gHDU+dVvEA7IA6KO4Y5CF/hmGx4fypxjXk=;
	b=yUQ1hwZQfROow+e0b8s3y6qfCyHMxAwEK1KCqnhoDrkWv0fA9POAJq41+Jg6xWfOa/aE
	 Ua/AlB9fpONgkJXGAY2v4JLwjgrGyUBwFHWN3Qq3RjuO9xG1WUECmhpQqdgZeCXoGSgxv
	 gmfhPhQOShRdhC/XMT3BkwGS/S/e/ttUmGNEcH0Dsx3XptfIQt4+jXjqeXwWj2Ol2kczi
	 5DAJzlCZu0KfiX07pdOnnro5QMoDu+rO+kpuacvINv8M4Bjr5tRSdKhVK6fgLusNBF8Pr
	 2nOghYBy7ip63vX9cTXfDyvMC+JLSmYlBv/aDDMM9Vh2Li7wjA9Sw9em0pjrZYiD7CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESPDLDVG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE3606A31D;
	Thu, 17 Dec 2026 20:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESPDLDVG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215981F000D9;
	Thu, 17 Dec 2026 20:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539046;
	bh=UiQxeQEq9gHDU+dVvEA7IA6KO4Y5CF/hmGx4fypxjXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ESPDLDVG8yGK02K8sAA3szLOS7KUwcjwSqBxkvsl4uqvx7+MfCGoAQk2SEUWVRBRl
	 BvuTzeAqTxRNkKgyxvhHHYWjA8BLp7A/29IZ/5hXhf8voNdKKOAvLpA0Dmjswki9uS
	 Zmah5JVzadDNa8DAsRM9E89CMcrjTmYzTz3OTpuap1e9TNfYqCJWB/0HdjdZ0BWSEj
	 NyS9PyK0KIxrRCtg+A/q1y8zma+I+MyGyLTzzK5stZZCqFirELxJgrkuZ09gkP2PRS
	 zsm3xAAvEeCOP0ZNZQo5swSmPuq7RTzZQ2u71eIIKGaZC7jpzBqkvfMVDEz9pjH41G
	 7SCoMuAB4IKBg==
Message-ID: <sashiko-outbox-276179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] dmaengine: remove struct dma_chan::dev
Reply-To: sashiko-reviews@lists.linux.dev
To: Frank.Li@oss.nxp.com
Cc: ntb@lists.linux.dev, dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261217-clean_dma_chan_dev-v1-3-9c8c428984a8@nxp.com>
References: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
 <20261217-clean_dma_chan_dev-v1-3-9c8c428984a8@nxp.com>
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
Date: Thu, 17 Dec 2026 20:24:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: removing dma_chan::dev breaks ioat_kobject_add()
  build
--

commit 030a9e964416eb5e8e8c75913bf13bdffe426580
Author: Frank Li <Frank.Li@nxp.com>

dmaengine: remove struct dma_chan::dev

This commit removes the legacy dev alias from struct dma_chan in favor
of chan_dev.

> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 805668fbe4376..6de2a196c38ef 100644
> --- a/include/linux/dmaengine.h
> +++ b/include/linux/dmaengine.h
> @@ -352,14 +352,8 @@ struct dma_chan {
> =20
>  	/* sysfs */
>  	int chan_id;
> -	union {
> -		struct dma_chan_dev *chan_dev;
> -		/*
> -		 * Use chan_dev; dev will be removed once all users are
> -		 * converted.
> -		 */
> -		struct dma_chan_dev *dev;
> -	};
> +	struct dma_chan_dev *chan_dev;
> +
>  	const char *name;
>  #ifdef CONFIG_DEBUG_FS
>  	char *dbg_client_name;

[Severity: High]
Does removing struct dma_chan::dev break the build when CONFIG_INTEL_IOATDMA
is enabled?

ioat_kobject_add() in drivers/dma/ioat/sysfs.c still accesses
&c->dev->device.kobj on struct dma_chan *c.  Because CONFIG_INTEL_IOATDMA
depends on PCI && X86_64 && !UML, non-x86_64 allyesconfig builds skip this
file, while x86_64 builds with INTEL_IOATDMA enabled will fail to compile.

Converting ioat_kobject_add() to &dmaengine_chan_dev(c)->kobj before or in
this commit would avoid the build failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-clean_dma_=
chan_dev-v1-0-9c8c428984a8@nxp.com?part=3D3
