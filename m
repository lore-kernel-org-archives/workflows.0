Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426664;
	b=GNjbYh4RhSEaNoI4ZFjoZkL+TU2BAWMN0g78KgZ1n9zIwTuVEyU3m7msSOhnlWaToLA7
	 uXAwIjbR516V+Qt55MOg7VulOmbOrOsqh1qzB7vgqYM9JA8iT1k/dGzcd5kyJ+VdXJoaV
	 eYpsZUGVrd974wQnd25vd9Z8Nna5HCuVAawc8gTyJzajwfYTW0OT+lTPuL4s4OEE0kUix
	 pTioIprQIqWOgFP6KG+xBQ6f4H/IRLvsEhtVLvezKTLjJqI8ZULwoLsSKolEsMRhWSEP4
	 sWZNNj49uRtHchGqK7H0NSFTeRTjXZ1AZYtjGSqt9S5EQioN51s0wntQrg74Oc6SdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426664;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3C1pNKIIaQMn02oQ48wzpTWNFcc58KAANRH6Cx1Knak=;
	b=uAdHMG8TSzGfvHMbqD8SD//r1CF0Ksley5lqS+nYlK41J4P7fihL8p6Fx0vh9JCC3oJC
	 00Lm6l3R2IMuy1YGrF7lMpaYp4Ey6EzCOHd23zT/PDzmwPFxqifAdL+TwRA3kT+S9IxTq
	 POsIky1thg+UTuKIJH0nGodSdcQlx3zR7pK0+gIS3z5NN44j3fVvpCEsRdR13Yr89z46N
	 OSr7p10i4KcixrxyUzL9atk9fwsEv1kdUkjuEOeXX9tDdqCAYEplJ8rp/N7gNLOs1PFDe
	 fH8I2zRTEP4XtsglBrSS8678vjsA7OdaTIgVUcZQOYzQTzrUCxT4koodn4aXKKnFd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ugNA5RPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405DF606A32C;
	Fri,  4 Dec 2026 23:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ugNA5RPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401321F00936;
	Fri,  4 Dec 2026 23:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796426663;
	bh=3C1pNKIIaQMn02oQ48wzpTWNFcc58KAANRH6Cx1Knak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ugNA5RPszUmXODY95qW+T02QOf7dIN20IcpaquviOIvTiXR4Q+s7kS67+4mpH68ap
	 VAHQzdxBUUYpg1QIVPYzPIQi7orzoBXzsN75AewS6IrC66j4N7/xhpARwLjj/WPrvG
	 L93cOFTQFe9T7je8dI193V7TlNGnCO+PWFH2jMok=
Date: Sat, 5 Dec 2026 08:24:21 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Srinivas Eeda <srinivas.eeda@oracle.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Todd Vierling <todd.vierling@oracle.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs: process: Update Oracle's hardware embargo
 ambassador
Message-ID: <2026120508-duh-stole-5364@gregkh>
References: <20261204210253.215808-1-srinivas.eeda@oracle.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204210253.215808-1-srinivas.eeda@oracle.com>

On Fri, Dec 04, 2026 at 09:02:16PM +0000, Srinivas Eeda wrote:
> Unfortunately Konrad Rzeszutek Wilk has left Oracle. Nominating
> Todd Vierling as it's ambassador for the embargoed hardware issues
> process.
> 
> Signed-off-by: Todd Vierling <todd.vierling@oracle.com>
> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> ---
> v1 -> v2: got Todd's signed-off-by

{sigh}

Please do this properly, this patch is obviously not correct.  You need
to have someone who is an experienced member of the Linux kernel
community to be on this list.  I'll just submit a patch now to drop
Konrad's name here, until you all can find another sucker^Wdeveloper who
is willing to take up the role.

thanks,

greg k-h
